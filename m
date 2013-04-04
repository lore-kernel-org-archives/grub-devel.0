Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNqQp-0000LU-Db
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2013 16:06:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1UNpuh-0007wN-BE
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:33:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1UNpub-0005gv-UZ
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:33:35 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:34760)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1UNpub-0005gq-QC
	for grub-devel@gnu.org; Thu, 04 Apr 2013 15:33:29 -0400
X-Authority-Analysis: v=2.0 cv=XL2yuHdE c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=z55uD49gxukA:10 a=gH2l33NO9zgA:10
	a=8yPQW6LNhb8A:10 a=S1A5HrydsesA:10 a=Fdkxr_5KmFUA:10
	a=fxJcL_dCAAAA:8 a=gI-ExQyv8DYA:10 a=-gd0-ZQsAAAA:8
	a=QfKxxUxMAAAA:8 a=LNxtPt8qvq8uEzBQ1sUA:9 a=pvA44qeTxYYA:10
	a=sqgUTMtBlRwA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:53571] helo=[10.1.1.236])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id DB/DC-25887-885DD515; Thu, 04 Apr 2013 19:33:29 +0000
Message-ID: <515DD588.5020804@ubuntu.com>
Date: Thu, 04 Apr 2013 15:33:28 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:17.0) Gecko/20130307 Thunderbird/17.0.4
MIME-Version: 1.0
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH 5/7] add imported "FDT" module for flattened device tree
	operations
References: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
	<515B41F9.1080409@ubuntu.com> <515DC4CB.8030606@gmail.com>
	<515DCE35.7070501@ubuntu.com>
	<20130404231526.65f76aab@opensuse.site>
In-Reply-To: <20130404231526.65f76aab@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Apr 2013 20:06:45 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 4/4/2013 3:15 PM, Andrey Borzenkov wrote:
> Actually list sets Reply-To, so it is not necessary reply-to-list.

Only badly behaved ones do.  This field is for the SENDER to set ( for
instance, if they do not want to get a duplicate reply and have the
reply only to to the mailing list ), not the mailing list.  See
http://www.unicom.com/pw/reply-to-harmful.html.

>> so please use reply-to-all instead.
> And I was so often chastised exactly for using reply-to-all.

Then they were wrong.

> So what do you suggest when one subscriber requests reply-to-list
> and another - reply-to-all?

Always use reply-to-all.  If a subscriber does not want to get a
direct reply, they can simply set the reply-to header to point to the
mailing list and they won't get a duplicate reply, but other people
who want the reply, or messages cross posted to multiple mailing lists
will not be broken.  Alternatively they can set up a filter to notice
when the message has been sent to both them and a mailing list they
subscribe to and delete the duplicate.  Another alternative is offered
by most mailing lists where you can configure it to not send you a
copy of the message if you are already listed in the to or cc.

Any way you do it, the onus is on the person not wanting the duplicate
to avoid it, not on everyone else, especially when doing so causes
some people who should get a copy of the message not to, which is much
more harmful than someone getting a duplicate copy they don't want.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRXdWIAAoJEJrBOlT6nu7543QIAMs3qO2yqDRVVChrUGtv54wt
M2VZx1+fyq3JJB3lvNQ1AfNAzqMFUZFK+rj3ugEdg1dCF0J+16kyMV4XO68wm4eb
k1vHxfrjFxL+6wzMLun5LYTDU1u2NjlYhnTktKxlsMJd6xslB8vC9MwnXrsCe1Xc
QCId4v5+FlM2Gt1kyf2MZzBEJ6CJfvds8i3DEA4GJJNGcylqd5gYLH5vyH9sveIP
mP+ahqdPT1xnKN4q/+TrZtnKwXIRIg/rSVBBNt9Rru4GFwv5zZ5bZyLNyq8ilc13
wR1l6EDB5SHBZp/7Tgk1/ZHBb8S9Wcwu4kK6BeTs+SwkTcIuMA9mN4l4AGI/klc=
=P+7M
-----END PGP SIGNATURE-----

