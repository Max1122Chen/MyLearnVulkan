#include "Application.hpp"
#include <cstdlib>
#include <exception>
#include <iostream>

int main()
{
    MyLearnVulkanApplication app;
    try
    {
        app.Initialize();
        app.MainLoop();
        app.Cleanup();
    }
    catch(const std::exception& e)
    {
        std::cerr << e.what() << '\n';
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
