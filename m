Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHhKj-0002y1-ED
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 11:48:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHhKg-0002xQ-P7
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:48:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHhKf-0002x0-0l
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:48:22 -0400
Received: from [199.232.76.173] (port=58922 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHhKe-0002wx-SC
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:48:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:10663)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHhKe-0003zk-5C
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:48:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1805142tia.10
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 08:48:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=fwFNBHy8keBJ6mQAqk//BHzj08IV/G4crBucZEw1GaY=;
	b=PMFSKu0Q5oRsx3jOivQW//FPgu9XtmhzX8alTJx/A2DnZhkK0FQUf2feoegttHDQqe
	xN30Hv0d/kdHMOJhVelhNmG+slD/eYuU7bX+dGiblBa/FrkkN+qQZNOSgb+zoxB/zFVI
	bWCkCkSvYMdWYeow2Zk0zY83SDMTWNQTc8zks=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=MtpqNIVtu801o910LQ/1rGNHaMhakgw5kZQbi6WqhTQtQYCbBj1i5+v7+WOpWV/1To
	ljV1WFoeQXcDTXmQbTDgqeDyCyZiYf8FfKhyisfQdc5NeaTf0XGmseyGip4aaV9hgSGg
	ONNNVQXYL04FyymcxQCQgNEDw/okFMjawXV/o=
Received: by 10.110.46.14 with SMTP id t14mr7214250tit.22.1215877698234;
	Sat, 12 Jul 2008 08:48:18 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 12 Jul 2008 08:48:18 -0700 (PDT)
Message-ID: <ca0f59980807120848y73d07804t11e3a25b8ff6e58@mail.gmail.com>
Date: Sat, 12 Jul 2008 23:48:18 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807120837p2eec02c1te9759d38ec41154f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
	<20080712152637.GA5235@thorin>
	<ca0f59980807120837p2eec02c1te9759d38ec41154f@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sat, 12 Jul 2008 15:48:23 -0000

On Sat, Jul 12, 2008 at 11:37 PM, Bean <bean123ch@gmail.com> wrote:
> On Sat, Jul 12, 2008 at 11:26 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Sat, Jul 12, 2008 at 11:16:31PM +0800, Bean wrote:
>>> On Sat, Jul 12, 2008 at 10:41 PM, Robert Millan <rmh@aybabtu.com> wrote:
>>> > On Wed, Jul 09, 2008 at 12:31:53AM +0800, Bean wrote:
>>> >> > -- I tried passing video=intelfb to linux; it worked under grub2-pc but
>>> >> > didn't improve anything under efi.
>>> >>
>>> >> intelfb doesn't work. The only way to see console in efi is to use
>>> >> video=vesafb or video=efifb.
>>> >
>>> > How come?  I thought intelfb used the bare hardware.
>>>
>>> The video register in efi mode is not setup in the same way as bios.
>>> There are two sets of register. In EFI, set A is completely zero,
>>> while set B have non-zero value. But in bios mode, both set have
>>> non-zero value. I guess this is because bios have text and graphic
>>> mode, while efi only have graphic mode. (text mode in efi is emulated)
>>
>> But isn't intelfb supposed to access the hardware without any support
>> from bios/vesa or efi?
>
> Intelfb uses the environment setup before, it doesn't try to
> reinitialize video registers.

Hi,

I think the real problem of intelfb is that it uses agp, which
requires video hardware to be configure properly. But if we use vesafb
or efifb, it uses the frame buffer, so as long as we setup video
information properly in grub2, we can see console output.

-- 
Bean


