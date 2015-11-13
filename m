Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxFVI-0003ip-2L
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35287)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFVC-0003ZL-OA
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFV7-0008Re-1U
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:58 -0500
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:33705)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFV6-0008RY-Th
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:52 -0500
Received: by obbww6 with SMTP id ww6so74714399obb.0
	for <grub-devel@gnu.org>; Fri, 13 Nov 2015 06:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=zrC0s+w0893TOZuyVrwJZJrnOjbQcozWuoUU0eM8XGU=;
	b=U4TkECkNpQN0NcNIM4QTdMn/gVojZ/5aZ8GzASvp/34p5YFnR42FOVWhjuHfF477Ps
	kRvkDIaB334+5f861B0W1Mg5XrknrOlg4yBQ0fO5XI3N1bTAvZYgVnoLQvfPfefMZrhn
	Lwhl6QHH1jPfeP55+9P2GcJBnKB166AO7pjsLamulFHju5dumgWkqBY1/8spyQ7OCzGe
	78PryLV18YcZ2AoTf1hEkwE5uMuCUDIZl8OcOX8Mv4wmIGkJcnA4AhY62+eU+WDz16w3
	SuyiwDxey9iLqoHZIN9dRtqgOXih23gb7UwZ7MCaGK0Bvbd9X+Hd3bK+A8UWMLBv6nJo
	ftIw==
MIME-Version: 1.0
X-Received: by 10.182.131.194 with SMTP id oo2mr12835178obb.84.1447425532455; 
	Fri, 13 Nov 2015 06:38:52 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Fri, 13 Nov 2015 06:38:52 -0800 (PST)
In-Reply-To: <5645F3F9.7030405@fb.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
Date: Fri, 13 Nov 2015 17:38:52 +0300
Message-ID: <CAA91j0XzU6MfSXb-6=C7Z3tS=fJwChFXhUWM1+=+wfYvqtRZVg@mail.gmail.com>
Subject: Re: [PATCH] efinet: check for broken firmware
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Josef Bacik <jbacik@fb.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::236
Cc: The development of GNU GRUB <grub-devel@gnu.org>, kernel-team@fb.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Nov 2015 14:39:02 -0000

On Fri, Nov 13, 2015 at 5:30 PM, Josef Bacik <jbacik@fb.com> wrote:
>>> @@ -291,6 +286,9 @@ grub_efinet_findcards (void)
>>>                                      0, &num_handles);
>>>     if (! handles)
>>>       return;
>>> +
>>> +  attributes = grub_snp_attributes();
>>> +
>>>     for (handle = handles; num_handles--; handle++)
>>>       {
>>>         grub_efi_simple_network_t *net;
>>> @@ -319,8 +317,7 @@ grub_efinet_findcards (void)
>>>            && GRUB_EFI_DEVICE_PATH_SUBTYPE (parent) ==
>>> GRUB_EFI_MAC_ADDRESS_DEVICE_PATH_SUBTYPE)
>>>          continue;
>>>
>>> -      net = grub_efi_open_protocol (*handle, &net_io_guid,
>>> -                                   GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
>>> +      net = grub_efi_open_protocol (*handle, &net_io_guid, attributes);
>>
>>
>> No, we cannot open exclusively here, it will destroy autocnfiguration
>> information we need later. You need to add conditional in open_card.
>
>
> The autoconfig stuff still works later for me but I can change it back.

Thaty would mean your firmware probably is SNP based and not MNP
based. But it will definitely break autoconfig for others - was there,
done that :)

