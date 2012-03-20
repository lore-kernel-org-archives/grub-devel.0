Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0QI-0003sp-FV
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:52:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Q9-0003qu-1s
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:52:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Q1-00046w-Hb
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:52:20 -0400
Received: from qmta09.westchester.pa.mail.comcast.net ([76.96.62.96]:53938)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0Q1-00046j-DV
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:52:13 -0400
Received: from omta07.westchester.pa.mail.comcast.net ([76.96.62.59])
	by qmta09.westchester.pa.mail.comcast.net with comcast
	id nqkj1i0031GhbT859qsCQ7; Tue, 20 Mar 2012 14:52:12 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta07.westchester.pa.mail.comcast.net with comcast
	id nqsC1i01V1T1lLC3TqsCRA; Tue, 20 Mar 2012 14:52:12 +0000
Date: Tue, 20 Mar 2012 14:52:12 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1813456438.243187.1332255132118.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <4F6895D7.2010402@gmail.com>
Subject: Re: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.62.96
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
X-List-Received-Date: Tue, 20 Mar 2012 14:52:29 -0000



----- Original Message -----
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Sent: Tuesday, March 20, 2012 10:36:07 AM
Subject: Re: Configure options questions

On 20.03.2012 15:16, jlcenter@comcast.net wrote:
>
> ----- Original Message -----
> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Sent: Tuesday, March 20, 2012 6:33:56 AM
> Subject: Re: Configure options questions
>
> On 20.03.2012 03:59, jlcenter@comcast.net wrote:
>> various modules
> Exact error message?
>
> Unfortunately, the messages scrolled by so quickly I wasn't able to see w=
hich ones.  In /etc/default/grub, I had added:
>
> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
>
> I think it was these.  They were added to grub.cfg by the 00_header when =
I ran grub-mkconfig.  Is there a way to get grub to pause on error, or to s=
tep through its execution at boot, so that I can capture which ones exactly=
?
The most likely reason is either lack of fonts or of language (e.g.
there is no en_US)

Ok, /boot/grub/fonts has unicode.pf2, /boot/grub/local has en_AU.mo, en_CA.=
mo & en_GB.mo, but no en_US*, & /boot/grub/themes/starfield/ has the follow=
ing:

blob_w.png        boot_menu_w.png       terminal_box_e.png
boot_menu_c.png   COPYING.CC-BY-SA-3.0  terminal_box_ne.png
boot_menu_e.png   dejavu.pf2            terminal_box_n.png
boot_menu_ne.png  README                terminal_box_nw.png
boot_menu_n.png   slider_c.png          terminal_box_se.png
boot_menu_nw.png  slider_n.png          terminal_box_s.png
boot_menu_se.png  slider_s.png          terminal_box_sw.png
boot_menu_s.png   starfield.png         terminal_box_w.png
boot_menu_sw.png  terminal_box_c.png    theme.txt

Since en_US is missing, should I manually add it from /usr/share/i18n/local=
es/?

Thanks.

    -John

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

