Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z7ef0-0006ZG-07
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2015 02:59:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58680)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7eex-0006Ys-ED
	for grub-devel@gnu.org; Wed, 24 Jun 2015 02:59:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7eew-0003X6-C7
	for grub-devel@gnu.org; Wed, 24 Jun 2015 02:59:47 -0400
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:33584)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z7eew-0003Ww-4m
	for grub-devel@gnu.org; Wed, 24 Jun 2015 02:59:46 -0400
Received: by laka10 with SMTP id a10so20251064lak.0
	for <grub-devel@gnu.org>; Tue, 23 Jun 2015 23:59:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=4xGpCrzrWQMUgZXZRoZjqMZVBy7rlYzY0CJa73WtIhs=;
	b=0w5R8J360tfb/sd27ynFsiB201FRjYxf4fG3th8ID3iaPUxy7XC9LlC73ZsRtScHoS
	Y+i+hUJpeZk+GsH0Fn+eQUS1uVHgB1lB7n0eBLMYgQC6i7cQbzS9QOwSPk4LvDkeGy24
	qAesgmJVwmAuZ4RviM6alYZXu4LKkR7eT3GL9wG669LSkrBAAyu5/6BC2Zg3e+w12aX6
	9Nzw19FV2iysoZFBKyNh8s9opWV2UI3N0pVtcbcaevF5xRvRwwqb+ri9/fuUZvwiqQ6u
	CT4TYmxZiqJUZ7yqAFoIy16G8EKhUwvpmUY3vkgiUEbrEblFq3pOj14dnqCeCzIrIegP
	fgTA==
MIME-Version: 1.0
X-Received: by 10.112.77.103 with SMTP id r7mr37934295lbw.63.1435129185211;
	Tue, 23 Jun 2015 23:59:45 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Tue, 23 Jun 2015 23:59:45 -0700 (PDT)
In-Reply-To: <5589971C.3070207@jelmail.com>
References: <1434445875-6846-1-git-send-email-john@lane.uk.net>
	<1434445875-6846-3-git-send-email-john@lane.uk.net>
	<20150620075404.1efc15d5@opensuse.site>
	<5589971C.3070207@jelmail.com>
Date: Wed, 24 Jun 2015 09:59:45 +0300
Message-ID: <CAA91j0XXOr0tiiX+Ys+3cm_yk=y4WLpN0ymro6g2Ji2wzyJbaA@mail.gmail.com>
Subject: Re: [PATCH 2/4] Cryptomount support key files
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: John Lane <grub@jelmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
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
X-List-Received-Date: Wed, 24 Jun 2015 06:59:48 -0000

On Tue, Jun 23, 2015 at 8:27 PM, John Lane <grub@jelmail.com> wrote:
>>> -    err = cr->recover_key (source, dev, hdr);
>>> +    err = cr->recover_key (source, dev, hdr, key, keyfile_size);
>> You never clear key variable, so after the first call all subsequent
>> invocations will always use it for any device. Moving to proper
>> callback data would make such errors less likely.
> It is cleared when the arguments are processed, specifically
> "grub_cmd_cryptomount" sets "key = NULL".

Right, missed it, sorry.

>>> +      keyfile_size = state[7].set ? grub_strtoul (state[7].arg, 0,
> 0) : \
>>> +                                     GRUB_CRYPTODISK_MAX_KEYFILE_SIZE;
>>> +

This must check keyfile_size, otherwise it meand buffer overwrite.

>>> +      keyfile = grub_file_open (state[4].arg);
>>> +      if (!keyfile)
>>> +        return grub_errno;
>>> +
>>> +      if (grub_file_seek (keyfile, keyfile_offset) == (grub_off_t)-1)
>>> +        return grub_errno;
>>> +
>>> +      keyfile_size = grub_file_read (keyfile, key, keyfile_size);
>>> +      if (keyfile_size == (grub_size_t)-1)
>>> +         return grub_errno;
>> If keyfile size is explicitly given, I expect that short read should be
>> considered an error. Otherwise what is the point of explicitly giving
>> size?
> A short read is accepted by the upstream "cryptsetup" tool. Its man page
> describes its "--keyfile-size" argument as "Read a maximum of value
> bytes from the key file. Default is to read the whole file up to the
> compiled-in maximum. The cryptomount command follows that rule.

It is not what my version of cryptsetup says.

From a key file: It will be cropped to the size given by -s. If there
is insufficient key material in the key file, cryptsetup will quit
with an error.

Which is logical. If I state that I want to have N bytes in a key,
getting less is error.

>>> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
>>> +  if (keyfile_bytes)
>>>      {
>>> -      grub_free (split_key);
>>> -      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> supplied");
>>> +      /* Use bytestring from key file as passphrase */
>>> +      passphrase = keyfile_bytes;
>>> +      passphrase_length = keyfile_bytes_size;
>>> +    }
>>> +  else
>> I'm not sure if this should be "else". I think normal behavior of user
>> space is to ask for password then. If keyfile fails we cannot continue
>> anyway.
> Not sure I follow you. This is saying that the key file data should be
> used if given ELSE ask the user for a passphrase.

What I mean - if user requested keyfile but keyfile could not be read,
we probably should fallback to interactive password.

I mostly think about scenario where keyfile is used to decrypt
/boot/grub; in this case we cannot continue if we cannot decrypt it
and we are in pre-normal environment where we cannot easily script. So
asking user for passphrase seems logical here.

