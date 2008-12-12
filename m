Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAzNN-0001DS-6g
	for mharc-grub-devel@gnu.org; Thu, 11 Dec 2008 23:11:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAzNK-0001B6-KA
	for grub-devel@gnu.org; Thu, 11 Dec 2008 23:11:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAzNJ-00019f-0K
	for grub-devel@gnu.org; Thu, 11 Dec 2008 23:11:38 -0500
Received: from [199.232.76.173] (port=43100 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAzNI-00019N-OT
	for grub-devel@gnu.org; Thu, 11 Dec 2008 23:11:36 -0500
Received: from ti-out-0910.google.com ([209.85.142.186]:17627)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LAzNH-0005Iz-Sc
	for grub-devel@gnu.org; Thu, 11 Dec 2008 23:11:36 -0500
Received: by ti-out-0910.google.com with SMTP id u5so880456tia.10
	for <grub-devel@gnu.org>; Thu, 11 Dec 2008 20:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=2tb9gC5qg7Zo7pmoBMfQu4qZQiuyWb9NYmnOOPxuQNw=;
	b=h7J3HTV23mg0vt3knzGzCaZtQcbRYhRheouXxbx+dQn2YJSWYgwrj9D6wUjBEE2DBy
	Jh4MNqRr4j4GaHX+sfJFwNWIyMkpyGPl8l6GIE6mzkljUPxgMZMHKRRBeSgPnuJTTqD9
	ZzQO4ZKe50rzw6BR6FgeCHftmQ1UM1BqrA4J0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sMzS+VMDCvthzUc96bRcOdoXBTZF+ypZ9Vnpl3BOh+xGOctiakEATkb4WwefDtYWly
	G8kjGu9hnck1w5euzNzeUPsYgZWM6AWiI5NL+adJMuEHbxtMRyhp28XyPGdYqKL34Opv
	68nlPpQQS2ciDGmwsVaFV6Hq65cgSjn7zSTJE=
Received: by 10.110.15.19 with SMTP id 19mr77036tio.41.1229055092837;
	Thu, 11 Dec 2008 20:11:32 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Thu, 11 Dec 2008 20:11:32 -0800 (PST)
Message-ID: <ca0f59980812112011m137e2451hf03e5ab9b84cc2ae@mail.gmail.com>
Date: Fri, 12 Dec 2008 12:11:32 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <309a0db40812102326k6f4ecfb4n85a277b405b1b38c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <309a0db40812090823k182369c1m4957c32c1b23b231@mail.gmail.com>
	<ca0f59980812101937g16ef5452mf634d80af6fef2a2@mail.gmail.com>
	<309a0db40812102326k6f4ecfb4n85a277b405b1b38c@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for PXE module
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
X-List-Received-Date: Fri, 12 Dec 2008 04:11:39 -0000

On Thu, Dec 11, 2008 at 3:26 PM, Alex Smith <alex@alex-smith.me.uk> wrote:
> On Thu, Dec 11, 2008 at 3:37 AM, Bean <bean123ch@gmail.com> wrote:
>> On Wed, Dec 10, 2008 at 12:23 AM, Alex Smith <alex@alex-smith.me.uk> wrote:
>>> Hi,
>>>
>>> A while ago I submitted a bug to the GRUB bugtracker with a patch
>>> attached to fix the PXE module
>>> (https://savannah.gnu.org/bugs/index.php?24661). It doesn't seem to
>>> have been noticed so I'm submitting it here too.
>>>
>>> The PXE TFTP API only allows one open connection at any one time. The
>>> PXE module in GRUB2 has code to handle this in some places, but in
>>> other places (grub_pxefs_open and grub_pxefs_close) it is not handled,
>>> causing errors. For example, when I try to insert the multiboot module
>>> from PXE, that wants to insert the _multiboot module, resulting in the
>>> PXE call failing because 2 connections are being made.
>>>
>>> I've attached a patch which handles this properly in grub_pxefs_open()
>>> and grub_pxefs_close(). With these changes made I can successfully
>>> load GRUB2 from PXE, and boot a kernel.
>>
>> Hi,
>>
>> Thanks for the patch. It looks good to me, would you please add the
>> changelog entry so that I can commit it to svn ?
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> I've attached an updated copy of the patch with a ChangeLog entry.

Hi,

Thanks a lot, patch committed.

-- 
Bean


