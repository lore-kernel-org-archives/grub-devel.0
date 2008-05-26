Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0deC-0002px-Nw
	for mharc-grub-devel@gnu.org; Mon, 26 May 2008 10:26:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0deB-0002pU-Ig
	for grub-devel@gnu.org; Mon, 26 May 2008 10:25:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0de6-0002nH-NJ
	for grub-devel@gnu.org; Mon, 26 May 2008 10:25:58 -0400
Received: from [199.232.76.173] (port=56273 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0de6-0002nC-Jl
	for grub-devel@gnu.org; Mon, 26 May 2008 10:25:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:31055)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0de2-0008RN-UC
	for grub-devel@gnu.org; Mon, 26 May 2008 10:25:54 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2176907tia.10
	for <grub-devel@gnu.org>; Mon, 26 May 2008 07:23:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=F+XQiGd8OFtAOCUqKL3ORE7H7FOKR8N9sZV3yNMgqZw=;
	b=UZsESaLzOKb2J2W4s5HlKVK41bsn5DjnVAbuKI9wkPCZd6Hk/NH3zoQvGTF7J6YkPTXgHPWjxnybHZnakjZ8UXSXQNpPW+YPULVafafo3R3Z1HnUnWqS4t41b/RWqHfwAkG4/F3miWdUDIum+8elYuOhfzrkEkceeAlZMR6mj5I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=vrJY/96lC3jd3NN9Mek0haqVjZffzup2YtYwtUQmbW+b9rwA1jB3n6fAIyRFzIxUOfUH74RMYxuX8jOUezlsD0kjFrKRtIWxROaPwvnaK3gl7O3LdgbSTQOaDAZ+eMn9sVWth8ctpPC9MYSkgzbbip8UGrVf4QyzmZJesH/AGrM=
Received: by 10.110.37.3 with SMTP id k3mr29821tik.29.1211811814225;
	Mon, 26 May 2008 07:23:34 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 26 May 2008 07:23:34 -0700 (PDT)
Message-ID: <ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
Date: Mon, 26 May 2008 22:23:34 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <483ABA62.6080308@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
	<483ABA62.6080308@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Mon, 26 May 2008 14:25:59 -0000

On Mon, May 26, 2008 at 9:25 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> On Sun, May 25, 2008 at 11:48 PM, Isaac Dupree
>> <id@isaac.cedarswampstudios.org> wrote:
>>>
>>> (oh, since I'm running a 32-bit Linux on my 64-bit machine right now, I'm
>>> not sure if I'll actually be a useful tester?)
>>
>> BTW, it's really easy to test efi image with the latest refit. Just
>> install refit 0.11 in OS X, and it would be used as the default boot
>> manager. Then, copy an efi image to / or /efi/xxxx/ of any
>> fat/ext2/ext3/hfs+/reiserfs partition (remember to install the fs
>> module, though), and it show up automatically in the boot menu.
>>
>> You can verify it with refit 0.9 which use ia32 image. Download the
>> binary package, extract refit.efi to the root directory, and it should
>> be in the menu. When you choose it, it would say unsupported image.
>
> (refit 0.9 worked for me in OSX, I don't remember whether I'm using 0.9 or
> 0.10 right now)
>
> But I'm sure I was building an ia32 grub2, and refit quite happily loaded
> that image -- it was just was in grub2 "rescue mode" for that old efi grub2.

Oh, you're lucky, the ia32 image doesn't work for me. Perhaps apple
change the firmware for the new modals.

>
> And I meant that if I had to compile anything grub2, I wasn't sure if a
> 32bit Linux could make a 64bit grub efi image.. but if you can make the
> image, then no problem at all!

With the cross compilation tool, it's possible to create 64bit image
in 32bit environment. In debian, all you need to do is install the
grub-multilib package and use the -m64 compile option in gcc.

-- 
Bean


