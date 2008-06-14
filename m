Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7Y09-0006XV-9t
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 11:49:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7Y05-0006V1-Rg
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:49:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7Y03-0006Ti-W6
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:49:09 -0400
Received: from [199.232.76.173] (port=59433 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7Y03-0006Ta-QT
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:49:07 -0400
Received: from mx20.gnu.org ([199.232.41.8]:39553)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7XVp-0004KK-Ra
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:17:54 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1K7UBm-0007cn-4x
	for grub-devel@gnu.org; Sat, 14 Jun 2008 07:44:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7U9o-0000iH-8I
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:42:57 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7UBK-0001XX-9j
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:44:30 +0200
Date: Sat, 14 Jun 2008 13:44:30 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080614114430.GC5636@thorin>
References: <275d2ee70806130834r54e97d41h44588683ae7c9f3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <275d2ee70806130834r54e97d41h44588683ae7c9f3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: riscos grub2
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
X-List-Received-Date: Sat, 14 Jun 2008 15:49:10 -0000

On Fri, Jun 13, 2008 at 05:34:17PM +0200, Michael Grunditz wrote:
> Hello
> 
> I have tried to compile riscos grub2 on linux/x86. I tried with a
> arm-linux-gnu compiler and a arm-elf compiler.
> Grub builds but when I try to run it I only get "Welcome to grub", then
> 
> b56c in function grub_env_find
> ..snip..
> 21a54b0 in shared library function.
> 
> The reason why I am doing this is because I try to port AROS to my riscpc.

There was someone working on a riscos port of GRUB, but it wasn't finished.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


