Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7DxH-00024Z-Av
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 10:06:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7DxF-00024E-93
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:06:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7DxE-000242-DH
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:06:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7DxE-00023z-BB
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:06:44 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7DrC-0004jc-Mj
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:00:30 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C7DrB-0007x5-UO
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:00:30 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20040914111736.GB27081@openbios.org>
References: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
	<20040914111736.GB27081@openbios.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6FB8B4B1-0656-11D9-981C-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 09:00:29 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec798b1260a77b91ffc62097b08fba53dc81350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] shrink grubof build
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
X-List-Received-Date: Tue, 14 Sep 2004 14:06:45 -0000

On Sep 14, 2004, at 6:17 AM, Stefan Reinauer wrote:

> * Hollis Blanchard <hollis@penguinppc.org> [040914 02:59]:
>> This patch shrinks the size of the 'grubof' binary from >300K to ~60K
>>
>> 2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>
>>
>> 	* conf/powerpc-ieee1275.rmk (grubof_LDFLAGS): add -N and -S
>
> I see that -S makes sense (stripping debugger symbols), but -N (setting
> text sections to writable) I don't fully understand...

That's what Marco and I said as well. :) However, that flag is used in 
the i386 build, and shrinks the PPC binary significantly as well.

The full description is this:
	-N
	--omagic
	Set the text and data sections to be readable and writable. Also, do 
not page-align
	the data segment, and disable linking against shared libraries.
(The text segment would need to be marked writeable if the data segment 
is not page-aligned.)

I don't know what "disable linking against shared libraries" entails, 
but that may be the trick.

-Hollis



