--------------------------------------------------------------------------------
{-# LANGUAGE OverloadedStrings #-}
import           Data.Monoid (mappend)
import           Hakyll

--------------------------------------------------------------------------------
main :: IO ()
main = hakyllWith config $ do
    match "assets/images/*" $ do
      route idRoute
      compile copyFileCompiler

    match "assets/css/*" $ do
        route   idRoute
        compile compressCssCompiler
    
    match "contact.markdown" $ do
        route $ setExtension "html"
        compile $ pandocCompiler
          >>= loadAndApplyTemplate "_layouts/default.html" defaultContext
          >>= relativizeUrls

    match (fromList ["resume_fr.html", "resume_en.html"]) $ do
        route  idRoute
        compile $ getResourceBody
                >>= loadAndApplyTemplate "_layouts/resume.html" defaultContext 
                >>= loadAndApplyTemplate "_layouts/about.html" defaultContext 
                >>= loadAndApplyTemplate "_layouts/default.html" defaultContext 
                >>= relativizeUrls

    match (fromList ["index.html"]) $ do
        route  idRoute
        compile $ getResourceBody
                >>= loadAndApplyTemplate "_layouts/about.html" defaultContext 
                >>= loadAndApplyTemplate "_layouts/default.html" defaultContext 
                >>= relativizeUrls
    
    match "_layouts/*" $ compile templateBodyCompiler


--------------------------------------------------------------------------------
config :: Configuration
config = defaultConfiguration
  { 
    destinationDirectory = "docs"
  }
