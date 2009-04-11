Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsXmd-00068A-Ob
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 03:37:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsXmb-00066d-8d
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:37:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsXmW-00060a-2I
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:37:44 -0400
Received: from [199.232.76.173] (port=50636 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsXmV-00060P-Ru
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:37:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:39516)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LsXmV-00041t-DC
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:37:39 -0400
Received: by ti-out-0910.google.com with SMTP id y8so968035tia.10
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 00:37:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Cre7selXRPZYzwS8GAktMJD+qa+GN4esosiFB+jWP1k=;
	b=Fb6nTxI4/hCKaKbBcL5Vi3OmNWS3t+0pv6yl6o/AKG+yCLiclyremePJhITN6e2Muj
	gnnCv9MryG2el7KXCxb8hGY7O8QPH/Q60fpdDOeQJ+mM1+GzT7SqdLvFgQ071ymQWPa/
	dbmn5dZipq4ikTaXc2Pjw09JST8eG9mQgmLBs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UssqR4PcSGBMOqmN55qd/yib793E4pOX48rsxyfZt7Gcv9gll/LAfe6kXFtXWPdYe2
	iLBq1l91CL2UQSHgAw6X4EkB34YHGCSJzSp0x8JgTOS6X4VR5jFd1Cf4rYdUOfOtMgDX
	X5fDpoM3TYFZLuVhEnqbGGOhjUZiU4UXN5Rg4=
MIME-Version: 1.0
Received: by 10.110.84.3 with SMTP id h3mr5988031tib.22.1239435455639; Sat, 11 
	Apr 2009 00:37:35 -0700 (PDT)
In-Reply-To: <f8b073790904101454k27ff78b1nc415c70194d8e159@mail.gmail.com>
References: <f8b073790904101454k27ff78b1nc415c70194d8e159@mail.gmail.com>
Date: Sat, 11 Apr 2009 15:37:35 +0800
Message-ID: <ca0f59980904110037y304075b7n87184e1b702bb73c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Sat, 11 Apr 2009 07:37:45 -0000

On Sat, Apr 11, 2009 at 5:54 AM, Daniel Nebdal <dnebdal@gmail.com> wrote:
> Bean wrote:
>> Hi,
>>
>> Please try the btx loader in /boot/loader, which I believe to be
>> 32-bit even in amd64 freebsd. The btx loader is an a.out executable,
>> grurb2 has supported for it already.
>
> Ah, just noticed I replied to this before subscribing, so the copy to
> the list bounced.
> Let's try again.
>
> The BTX loader starts, yes - but the reason I'm using GRUB2 in the
> first place is to skip it,
> since it doesn't seem to support logical partitions.

Hi,

Oh, thanks for the information. The 32-bit bsd kernel is basically an
elf image that needs a little address translation:

physical address = virtual address & 0xFFFFFF

I think the principle can be applied to 64-bit kernel as well, it
shouldn't be difficult to add support for it.

-- 
Bean


