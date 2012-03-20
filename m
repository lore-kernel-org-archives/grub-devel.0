Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0Fy-0005lk-3B
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:41:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Fr-0005kj-Fm
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:41:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Fp-0001Y0-Fq
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:41:43 -0400
Received: from qmta12.westchester.pa.mail.comcast.net ([76.96.59.227]:49841)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Fp-0001Xt-Bs
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:41:41 -0400
Received: from omta19.westchester.pa.mail.comcast.net ([76.96.62.98])
	by qmta12.westchester.pa.mail.comcast.net with comcast
	id np6G1i00227AodY5Cqhgoi; Tue, 20 Mar 2012 14:41:40 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta19.westchester.pa.mail.comcast.net with comcast
	id nqhg1i00G1T1lLC3fqhgnr; Tue, 20 Mar 2012 14:41:40 +0000
Date: Tue, 20 Mar 2012 14:41:40 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <176341909.242462.1332254500553.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <4F6894D5.5060204@gmail.com>
Subject: Re: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.59.227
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
X-List-Received-Date: Tue, 20 Mar 2012 14:41:49 -0000



----- Original Message -----
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Sent: Tuesday, March 20, 2012 10:31:49 AM
Subject: Re: Configure options questions

On 20.03.2012 15:16, jlcenter@comcast.net wrote:
> Unfortunately, the messages scrolled by so quickly I wasn't able to see w=
hich ones.  In /etc/default/grub, I had added:
>
> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
Very unlikely.
> I think it was these.  They were added to grub.cfg by the 00_header when =
I ran grub-mkconfig.  Is there a way to get grub to pause on error, or to s=
tep through its execution at boot, so that I can capture which ones exactly=
?
Do you have any real problem?

Thanks for responding.  Yes, at boot, I got these errors, then it dropped t=
o the initramfs prompt.  I was trying to eliminate the errors first, to det=
ermine if these were the cause of the boot failure.

HTH

    -John

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

