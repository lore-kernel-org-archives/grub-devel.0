Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZGEj-0002GG-HY
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2009 22:03:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZGEh-0002GB-Oq
	for grub-devel@gnu.org; Mon, 16 Feb 2009 22:03:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZGEh-0002Fz-0M
	for grub-devel@gnu.org; Mon, 16 Feb 2009 22:03:03 -0500
Received: from [199.232.76.173] (port=56717 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZGEg-0002Fw-KG
	for grub-devel@gnu.org; Mon, 16 Feb 2009 22:03:02 -0500
Received: from ag-out-0708.google.com ([72.14.246.251]:31682)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LZGEf-0005tf-VA
	for grub-devel@gnu.org; Mon, 16 Feb 2009 22:03:02 -0500
Received: by ag-out-0708.google.com with SMTP id 26so3648372agb.10
	for <grub-devel@gnu.org>; Mon, 16 Feb 2009 19:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=jTF4h8IjFMWYIXdv7px4bIFm3/NtKwN60SxjpPbEViY=;
	b=PMydpoOeVIBSBSQqISmKOzYVMIHHTB5TIL9bhcU+/ZBEKTdc3y4nF/CL/v3StCBERn
	NvFzKS3s9oFXABrZ0SjFqpIo3kODE2PHF0JPfTqFkP8pQ51i57JONnbi6WRDuT8TZQoS
	Cc2kB2mBhdvH8Wi820We+RQV4EvGsQUbwWqy8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=iKLrdogLHwOSYeFiXv1ygBo9hzz2wfYRHyWn3gvk9oPsSaLM5To/UKT0ACCpvDOSPj
	R6fUC6YVxeGkHslaYvrE4e0KyxFzRuiBi/6CNQBKJ9OA6GHoNnE/E81rCiaZUp11z/ko
	WOdm1VaVaxwIYtEyL7XSBNc9kUPUCpq6kcreY=
MIME-Version: 1.0
Received: by 10.110.7.18 with SMTP id 18mr4852782tig.39.1234839779507; Mon, 16 
	Feb 2009 19:02:59 -0800 (PST)
In-Reply-To: <48f46e890902161856p59ea40acxdb26903f02d3238f@mail.gmail.com>
References: <4999EE71.100@gmail.com>
	<48f46e890902161856p59ea40acxdb26903f02d3238f@mail.gmail.com>
Date: Tue, 17 Feb 2009 11:02:59 +0800
Message-ID: <ca0f59980902161902s183101b7jed2df851f0652d21@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub_machine_fini on efi systems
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
X-List-Received-Date: Tue, 17 Feb 2009 03:03:04 -0000

On Tue, Feb 17, 2009 at 10:56 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
> There is also a problem with Apple 64 bit grub.efi booting ubuntu 2.6.27
> linux in which the kernel is booted and starting but all video is lost after
> the boot command. I don't know if there may be a connection.
>  A temporary fix is to change Video frame buufer settings in
> /loader/i386/efi/linux.c:
> grub_find_video_card and grub_linux_setup_video
> Then proceeds to the next bug (libata hangup during initrd ).

Hi,

What's your frame buffer address, does grub_find_video_card detect it wrong ?

-- 
Bean


