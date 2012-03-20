Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0lt-0003iz-2j
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 11:14:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58580)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0ll-0003gn-4p
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:14:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0lg-0008De-6H
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:14:40 -0400
Received: from qmta11.westchester.pa.mail.comcast.net ([76.96.59.211]:59535)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SA0lg-0008DX-29
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:14:36 -0400
Received: from omta11.westchester.pa.mail.comcast.net ([76.96.62.36])
	by QMTA11.westchester.pa.mail.comcast.net with comcast
	id nrBP1i00D0mv7h05BrEbn7; Tue, 20 Mar 2012 15:14:35 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta11.westchester.pa.mail.comcast.net with comcast
	id nrEb1i00v1T1lLC3XrEbHr; Tue, 20 Mar 2012 15:14:35 +0000
Date: Tue, 20 Mar 2012 15:14:35 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1126756475.244542.1332256475490.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <4F689937.7040407@gmail.com>
Subject: Re: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.59.211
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
X-List-Received-Date: Tue, 20 Mar 2012 15:14:47 -0000


----- Original Message -----
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Sent: Tuesday, March 20, 2012 10:50:31 AM
Subject: Re: Configure options questions

On 20.03.2012 15:41, jlcenter@comcast.net wrote:
>
> ----- Original Message -----
> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Sent: Tuesday, March 20, 2012 10:31:49 AM
> Subject: Re: Configure options questions
>
> On 20.03.2012 15:16, jlcenter@comcast.net wrote:
>> Unfortunately, the messages scrolled by so quickly I wasn't able to see =
which ones.  In /etc/default/grub, I had added:
>>
>> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
> Very unlikely.
>> I think it was these.  They were added to grub.cfg by the 00_header when=
 I ran grub-mkconfig.  Is there a way to get grub to pause on error, or to =
step through its execution at boot, so that I can capture which ones exactl=
y?
> Do you have any real problem?
>
> Thanks for responding.  Yes, at boot, I got these errors, then it dropped=
 to the initramfs prompt.  I was trying to eliminate the errors first, to d=
etermine if these were the cause of the boot failure.
If you get as far as initramfs prompt at all, it's very unlikely that
GRUB has done anything wrong

Thanks, that's good to know.  Should I assume that the messages were more c=
osmetic than not?  If anything is missing that I need to add or fix, please=
 let me know.  Otherwise, I'll concentrate on troubleshooting initramfs.

Thanks, again.

    -John




