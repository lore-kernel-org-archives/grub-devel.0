Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z7jO3-0007Bh-KL
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2015 08:02:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7jNx-00076F-Tp
	for grub-devel@gnu.org; Wed, 24 Jun 2015 08:02:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7jNw-00038B-KG
	for grub-devel@gnu.org; Wed, 24 Jun 2015 08:02:33 -0400
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:33406)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7jNw-00037h-8H
	for grub-devel@gnu.org; Wed, 24 Jun 2015 08:02:32 -0400
Received: by lbbvz5 with SMTP id vz5so24873083lbb.0
	for <grub-devel@gnu.org>; Wed, 24 Jun 2015 05:02:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Kdxb266DqrAqAF/SX4qyn91gVdpQTN+WPDekkjrEcEo=;
	b=XwpDxq+sV8b16ekBmR0hrE22JRcI77idPYaPzVT8vKto0P23us/zS+4su4xqCThz6f
	iCKDLYJ2Ctcc0slisKyq7RptZnqIwZquf6Zg6i/qkvm4fBZ+rEYK9TvYz1JcBT1iu2C/
	AIUJrQ0ndc8fnSdDTC0ToD1e2xmUHU/uD0ZtEVXkgi6HzEdJ1CZvrS3gY90OqWeuheAa
	EN3u40WakRj2Do4ngOEPcPRS/gQOBfgpFq+BH8QIWYOYMPtzmn07aZMOlykCT+aMX451
	HUymhZ141CQLZjRbJiplG8L5VJKcmFjl+2Sg9s2+A/Pg5q/4WLiiGOXMgsnDgbG3nZ4h
	XtaA==
MIME-Version: 1.0
X-Received: by 10.152.179.106 with SMTP id df10mr8716619lac.92.1435147351314; 
	Wed, 24 Jun 2015 05:02:31 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Wed, 24 Jun 2015 05:02:31 -0700 (PDT)
In-Reply-To: <558A93D3.4070304@jelmail.com>
References: <1434445875-6846-1-git-send-email-john@lane.uk.net>
	<1434445875-6846-3-git-send-email-john@lane.uk.net>
	<20150620075404.1efc15d5@opensuse.site>
	<5589971C.3070207@jelmail.com>
	<CAA91j0XXOr0tiiX+Ys+3cm_yk=y4WLpN0ymro6g2Ji2wzyJbaA@mail.gmail.com>
	<558A93D3.4070304@jelmail.com>
Date: Wed, 24 Jun 2015 15:02:31 +0300
Message-ID: <CAA91j0XdYFXSToecEtW4hRy424ViqDUA3i8GB-eR+2gdUhGpzg@mail.gmail.com>
Subject: Re: [PATCH 2/4] Cryptomount support key files
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: John Lane <grub@jelmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 24 Jun 2015 12:02:38 -0000

On Wed, Jun 24, 2015 at 2:26 PM, John Lane <grub@jelmail.com> wrote:
>>>>> +
>>>>> +      keyfile_size = grub_file_read (keyfile, key, keyfile_size);
>>>>> +      if (keyfile_size == (grub_size_t)-1)
>>>>> +         return grub_errno;
>>>> If keyfile size is explicitly given, I expect that short read should be
>>>> considered an error. Otherwise what is the point of explicitly giving
>>>> size?
>>> A short read is accepted by the upstream "cryptsetup" tool. Its man page
>>> describes its "--keyfile-size" argument as "Read a maximum of value
>>> bytes from the key file. Default is to read the whole file up to the
>>> compiled-in maximum. The cryptomount command follows that rule.
>> It is not what my version of cryptsetup says.
>>
>> >From a key file: It will be cropped to the size given by -s. If there
>> is insufficient key material in the key file, cryptsetup will quit
>> with an error.
> This is equivalent to the "-l" or "--keyfile-size" option, not the "-s"
> or '--key-size' option.
>

Ah, right. Cryptography must be confusing, otherwise it is not secret :)

> It isn't the number of bytes in the key; it's the maximum number of
> bytes that is read from the key file. For LUKS the key file contains a
> passphrase which is then used to derive the key (pbkdf2 function). This
> argument allows a passphrase length to be given.
>
> My cryptsetup version is 1.6.6 and it says what I wrote above, which is
> also reflected in the current upstream head:
>
> https://gitlab.com/cryptsetup/cryptsetup/blob/master/man/cryptsetup.8#L635

I do not unterpret it your way.

>> Which is logical. If I state that I want to have N bytes in a key,
>> getting less is error.
> I can see your logic but I was just following the convention set down by
> cryptsetup.
> I can make it error if that's preferred but it isn't what cryptsetup does.

Hmm ...

https://gitlab.com/cryptsetup/cryptsetup/blob/master/lib/utils_crypt.c#L446

if (!unlimited_read && i != keyfile_size_max) {
log_err(cd, _("Cannot read requested amount of data.\n"));
goto out_err;
}

So yes, it reads as much as it can - unless it is explicitly requested
to read specific amount of data.

>>>>> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
>>>>> +  if (keyfile_bytes)
>>>>>      {
>>>>> -      grub_free (split_key);
>>>>> -      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
>>> supplied");
>>>>> +      /* Use bytestring from key file as passphrase */
>>>>> +      passphrase = keyfile_bytes;
>>>>> +      passphrase_length = keyfile_bytes_size;
>>>>> +    }
>>>>> +  else
>>>> I'm not sure if this should be "else". I think normal behavior of user
>>>> space is to ask for password then. If keyfile fails we cannot continue
>>>> anyway.
>>> Not sure I follow you. This is saying that the key file data should be
>>> used if given ELSE ask the user for a passphrase.
>> What I mean - if user requested keyfile but keyfile could not be read,
>> we probably should fallback to interactive password.
>>
>> I mostly think about scenario where keyfile is used to decrypt
>> /boot/grub; in this case we cannot continue if we cannot decrypt it
>> and we are in pre-normal environment where we cannot easily script. So
>> asking user for passphrase seems logical here.
>>
>
> I'll change it so that it falls back to passphrase if it cannot open the
> key file. This is in cryptodisk.c.
> Should it also fall back to passphrase on other errors (seek and read) ?

I do not right now see reasons to differentiate. Either we could read
key or not. Moreover, it pobably should fallback to pasphrase even if
key file is present but verification failed. We may add --silent or
similar if some use case emerges.

> The behaviour that I copied from elsewhere in the code was to exit with
> an error when these things happen.
>

User using cryptsetup in full blown Unix shell has much better ways to
handle such errors; we do not.

