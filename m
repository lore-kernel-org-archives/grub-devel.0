Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4iKf-0002gQ-T0
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2005 11:28:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4iKd-0002fe-SE
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:28:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4iKa-0002eN-Le
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:28:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4iKa-0002e2-Eb
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:28:44 -0500
Received: from [193.65.45.232] (helo=youzen.ext.b2.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4i5x-0001zT-FZ
	for grub-devel@gnu.org; Fri, 25 Feb 2005 11:13:37 -0500
Received: from cmouse (helo=localhost)
	by youzen.ext.b2.fi with local-esmtp (Exim 3.35 #1 (Debian))
	id 1D4i5u-0005hb-00
	for <grub-devel@gnu.org>; Fri, 25 Feb 2005 18:13:34 +0200
Date: Fri, 25 Feb 2005 18:13:34 +0200 (EET)
From: Aki Tossavainen <cmouse@desteem.org>
X-X-Sender: cmouse@youzen.ext.b2.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5118c6fb99a015e564cf60860935ce8d@penguinppc.org>
Message-ID: <Pine.LNX.4.58.0502251811380.21817@youzen.ext.b2.fi>
References: <421A4CEA.5030603@yahoo.fr>
	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>
	<421D89FF.9010508@yahoo.fr> <200502242030.04298.okuji@enbug.org>
	<04d445527a7c6174a4040ca0c217751b@penguinppc.org>
	<Pine.LNX.4.58.0502250913020.11536@youzen.ext.b2.fi>
	<421F118C.5000504@yahoo.fr>
	<5118c6fb99a015e564cf60860935ce8d@penguinppc.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Sender: Aki Tossavainen <cmouse@youzen.ext.b2.fi>
Subject: Re: [PATCHv2] dprintf implementation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Feb 2005 16:28:48 -0000


On Fri, 25 Feb 2005, Hollis Blanchard wrote:

> On Feb 25, 2005, at 5:52 AM, Vincent Pelletier wrote:
> >
> > grub_strword (string, word) : searches for word (a serie of
> > non-word-separators eventualy ended by word-separators) in string (a
> > succession of 0 or more words which can begin by word-separator(s))
>
> grub_strword looks a little overcomplicated; would something like this
> work?
>
Um, well, it does a lot of unnecessary expensive strcmp's there...

But if you add this, you can at least reduce them abit, since you are only
interested on the words.

> int
> grub_strword (const char *haystack, const char *needle)
> {
>      int pos = 0;
>      int found = 0;
>
>      while (haystack[pos]) {
>          /* Advance to next word. */
>          while (grub_iswordseparator (haystack[pos]))
>              pos++;
>
>          if (0 == grub_strcmp (&haystack[pos], needle))
>              {
>                  found = 1;
>                  break;
>              }
else {
  while (!grub_iswordseparator (haystack[pos]))
   pos++;
}


>      }
>
>      return found;
> }
>
> That assumes 'needle' contains no separator characters. I think that's
> a safe assumption, given that 'needle' should come from a list of
> #defines. Or we could even sanity-check that in grub_strword, which
> IMHO would still be simpler than your earlier code.
>
> Also, don't forget to add double spaces after periods in comments;
> otherwise the emacs^W"style" police will kick in your door and make you
> write 500 ChangeLog entries as punishment.
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


