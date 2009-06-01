Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB922-0003Fu-Vm
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 11:02:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB921-0003FA-H7
	for grub-devel@gnu.org; Mon, 01 Jun 2009 11:02:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB91w-0003Dz-D4
	for grub-devel@gnu.org; Mon, 01 Jun 2009 11:02:33 -0400
Received: from [199.232.76.173] (port=56241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB91w-0003Dt-5O
	for grub-devel@gnu.org; Mon, 01 Jun 2009 11:02:28 -0400
Received: from treacle.ucs.ed.ac.uk ([129.215.16.102]:60980)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1MB91v-0004aE-FW
	for grub-devel@gnu.org; Mon, 01 Jun 2009 11:02:27 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by treacle.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n51F2Qlv020130
	for <grub-devel@gnu.org>; Mon, 1 Jun 2009 16:02:26 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n51F2KCc011380
	for <grub-devel@gnu.org>; Mon, 1 Jun 2009 16:02:26 +0100 (BST)
Message-ID: <4A23ED7C.1060204@ed.ac.uk>
Date: Mon, 01 Jun 2009 16:02:20 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A23EA42.9080103@ed.ac.uk>
	<d7ead6de0906010754j47b45724i145d6ddc994413fe@mail.gmail.com>
In-Reply-To: <d7ead6de0906010754j47b45724i145d6ddc994413fe@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at treacle.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.16.102
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: background image support in for efi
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
X-List-Received-Date: Mon, 01 Jun 2009 15:02:33 -0000

Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Jun 1, 2009 at 4:48 PM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:
>   
>> I note that the vbe module is not created when compiling for efi platform.
>>
>> Am I right to assume then that splash images are not supported on the EFI
>> platform (i386 and x86_64).
>>
>> If adding it is a short/simple task I may consider it but knowing whether it
>> is worthwhile would be a useful start.
>>     
> This is authomatic once I complete vbe/framebuffer split (now I have
> time for it at last)
>   
Thank-you - I'll wait and happily test...

James

-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



