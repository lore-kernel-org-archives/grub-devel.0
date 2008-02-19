Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRMhM-0008UT-2m
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2008 02:15:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRMhK-0008Rg-AW
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:15:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRMhI-0008Pb-Ph
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:15:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRMhI-0008PY-Mr
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:15:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JRMhI-00011c-FL
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:15:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JRMhB-0008Di-KR
	for grub-devel@gnu.org; Tue, 19 Feb 2008 08:15:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JRMfW-0005IG-6t
	for grub-devel@gnu.org; Tue, 19 Feb 2008 08:13:34 +0100
Date: Tue, 19 Feb 2008 08:13:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080219071334.GA20277@thorin>
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
	<b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
	<rieo85-ek6.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<47BA2968.3090100@comcast.net>
	<20080219012552.07zm93ch40okkosw@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080219012552.07zm93ch40okkosw@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Tue, 19 Feb 2008 07:15:26 -0000

On Tue, Feb 19, 2008 at 01:25:52AM -0500, Pavel Roskin wrote:
> 
> Yes, I installed both GRUB 1 and GRUB 2, and loading core.img from  
> GRUB 1 is working fine.  But GRUB 2 cannot load its own core.img, and  
> neither can it load stage2:
> 
> grub> multiboot /boot/grub/core.img
> error: unknown ELF class

I think Bean made a patch to fix that (the same that implements *BSD boot).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


