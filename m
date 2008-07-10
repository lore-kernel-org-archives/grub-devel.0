Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGy4c-0003tY-RL
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 11:28:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGy4b-0003tR-EK
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:28:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGy4a-0003tF-FI
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:28:44 -0400
Received: from [199.232.76.173] (port=48711 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGy4a-0003tC-Bp
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:28:44 -0400
Received: from ag-out-0708.google.com ([72.14.246.240]:63812)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KGy4a-000122-2L
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:28:44 -0400
Received: by ag-out-0708.google.com with SMTP id 31so10538agc.10
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 08:28:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=VzCH+i7zKxDQJBy53TCZB4ecg7etQ2LoHC9Sx+LOcj8=;
	b=B/FbcEp6CQiY5TIes9my10Dj1JJ6WxKBQ7gwV8J9mh9WXj0Co9HPjcExwlMMySI/qM
	SskSEV6+JkJC4CYfXn++qz5ig2uaLkJi9TydU58Qlm1bNP7/RdxWOpZPEHqReY1lCRc+
	GUHL1HDo6XYHY2Y08FeNY+I1CwLVGkV7gxPuo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=uF28bE5YmFGt8v416//DWPX6PajyYnOUd4CMlL4Q1o4iMml74riGPJAJnVz7WzMwqh
	pfO0+0c//bUFzH+VcEcdQv0EBzwGx/4h2NzXzHoXpHB0xA8WNR4qk3slL4xofkB1n4vF
	Cyd8LOrigPJT7CzangBJHo8TitjyJvFpgyLhU=
Received: by 10.110.95.15 with SMTP id s15mr5414383tib.40.1215703720221;
	Thu, 10 Jul 2008 08:28:40 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 10 Jul 2008 08:28:40 -0700 (PDT)
Message-ID: <ca0f59980807100828s61d86f3cud5251010a1256d05@mail.gmail.com>
Date: Thu, 10 Jul 2008 23:28:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <891e76af0807100708n662fc0e8xdd6201602798c9c7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <891e76af0806291928r242db017wd0891a67f2301e68@mail.gmail.com>
	<20080706184147.GE22023@thorin>
	<891e76af0807061347l11946074r335341d8a272ead0@mail.gmail.com>
	<891e76af0807100708n662fc0e8xdd6201602798c9c7@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Thu, 10 Jul 2008 15:28:45 -0000

On Thu, Jul 10, 2008 at 10:08 PM, Lucas Gadani <lgadani@gmail.com> wrote:
> On Sun, Jul 6, 2008 at 5:47 PM, Lucas Gadani <lgadani@gmail.com> wrote:
>> On Sun, Jul 6, 2008 at 18:41, Robert Millan <rmh@aybabtu.com> wrote:
>>>
>>> Looks like it increases pc.mod code to store information that is only useful
>>> to the chainloader.  Is there a reason for not having the chainloader
>>> retrieve it?  (note that for disk access we have a cache)
>>
>> We would need to duplicate the code that iterates through the logical
>> partitions in the chainloader or we can change
>> pc_partition_map_iterate hook function to also receive
>> grub_pc_partition (we can't use the pc_partition_map_iterate cause the
>> hook function only receives a grub_disk_t and grub_partition_t, but
>> not the grub_pc_partition that's necessary to reconstruct the
>> partition info).
>
> What would be the best patch to get accepted into grub? I'm willing to
> code the patch, but first I'd like to know the best way to get
> comitted to grub.

Hi,

I don't know how many fields of partition table is actually used by
syslinux. But from your code, I get the sense that only the start
sector is used. If that's the case, there is no need to save the
partition entry, we can just set the value in chainloader.

-- 
Bean


