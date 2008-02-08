Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNYtB-00012c-JR
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 14:27:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNYtA-000129-Sk
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:27:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNYt9-00010K-EU
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:27:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNYt9-00010D-8L
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:27:55 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNYt8-0003mi-Qn
	for grub-devel@gnu.org; Fri, 08 Feb 2008 14:27:55 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNYt5-0007Ku-Qr
	for grub-devel@gnu.org; Fri, 08 Feb 2008 20:27:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNYrN-0008LT-GD
	for grub-devel@gnu.org; Fri, 08 Feb 2008 20:26:05 +0100
Date: Fri, 8 Feb 2008 20:26:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080208192605.GC24599@thorin>
References: <511f47f50802081053v6ad5efc1y889747ccbcf67883@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <511f47f50802081053v6ad5efc1y889747ccbcf67883@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: The menu passes too quickly.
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
X-List-Received-Date: Fri, 08 Feb 2008 19:27:57 -0000

On Sat, Feb 09, 2008 at 12:23:53AM +0530, shirish wrote:>
> set root=(hd1,1)
>   font (hd1,1)/usr/share/grub/unicode.pff ; then
>   set gfxmode=640x480
>   insmod gfxterm
>   insmod vbe
>   terminal gfxterm
> 

Ugh, that "; then" looks really bad.  Who told you to put that in your
grub.cfg ? :-)

Regenerate it with update-grub.  And if you get the "syntax error" infin loop,
just make sure you're running the latest version.  This is a bug we fixed a
while ago.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


