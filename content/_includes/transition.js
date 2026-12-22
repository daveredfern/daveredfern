/* Grow a clicked article title into the next page’s heading, and shrink it when going back */
{
	let title;
	const name = (event, url, isList) => {
		if (!event.viewTransition) return;
		title?.style.removeProperty('view-transition-name');
		title = isList
			? [document.activeElement, ...document.querySelectorAll('.posts a')].find(link => link.href == url)
			: document.querySelector('h1');
		title?.style.setProperty('view-transition-name', 'title');
	};
	addEventListener('pageswap', event => {
		const to = event.activation;
		name(event, to?.entry.url, to?.navigationType != 'traverse');
	});
	addEventListener('pagereveal', event => {
		const from = window.navigation?.activation;
		name(event, from?.from?.url, from?.navigationType == 'traverse');
	});
}
