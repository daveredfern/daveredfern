/* Say how much this page took to load, measured in the visitor’s own browser */
addEventListener('load', () => setTimeout(() => {
	const files = [...performance.getEntriesByType('navigation'), ...performance.getEntriesByType('resource')].map(file => file.encodedBodySize);
	if (files.every(Boolean)) document.querySelector('footer p').prepend(`This page took ${Math.round(files.reduce((a, b) => a + b) / 1000)} KB to load. `);
}));
