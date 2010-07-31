Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfCuN-0005U9-0J
	for mharc-grub-devel@gnu.org; Sat, 31 Jul 2010 10:19:27 -0400
Received: from [140.186.70.92] (port=55645 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfCuJ-0005Ss-8j
	for grub-devel@gnu.org; Sat, 31 Jul 2010 10:19:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfCuH-0000KB-4Z
	for grub-devel@gnu.org; Sat, 31 Jul 2010 10:19:23 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:59253)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OfCuH-0000Jq-0Z
	for grub-devel@gnu.org; Sat, 31 Jul 2010 10:19:21 -0400
Received: by iwn2 with SMTP id 2so2987327iwn.0
	for <grub-devel@gnu.org>; Sat, 31 Jul 2010 07:19:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=MRJJV+35VNwbSuHMiYCjMSgrxb9Iaa5Bbra/lMW0YFo=;
	b=Ams6OEk8TWj6cmtLny9LftnMR8boIyG7QUJx3UxqRe4ZaKiwamK7jfNH0I1lrNzKSY
	bJBHkN9NEdmxZBGI/CthD52cAIz6hBmPNw+/sAOqo65WOK3p+3rRXrVhJtQnLBTZX+FM
	LlWJcSzth9pYTIhJhbA6wjvRXoMOXGdQyrwvM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=wLc1HNtXiN4zkTxkK1EeUexM9YUTgsQ4e56LE2kNZJw2vJr7AdkLcXDDWcvJCzOqAP
	j3d/n4sWhRpP3OGJYaK6oGRoQt1pKG8HD9MBPVHtFY8GuGSBNzSSvZ10Ht7sOYMl5qnp
	xUW6Wx5EYvgNGLADhJZqi2fh5kjFFGprw1PHA=
MIME-Version: 1.0
Received: by 10.231.14.76 with SMTP id f12mr3443534iba.63.1280585960090; Sat, 
	31 Jul 2010 07:19:20 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.152.140 with HTTP; Sat, 31 Jul 2010 07:19:19 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007301401360.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
	<AANLkTimOWWxMjBXTtu9bY3C-q0V8xh4oefHJW52mz=uy@mail.gmail.com>
	<alpine.GSO.2.00.1007301401360.101472@oretfbsg.ybpny>
Date: Sat, 31 Jul 2010 16:19:19 +0200
X-Google-Sender-Auth: jTtMUhcZrdmkPjuU_Naaae4n79o
Message-ID: <AANLkTinCwuAmsGeMfCdXMpvHWiwPhXT_wWn=NsbRZNfU@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 31 Jul 2010 14:19:24 -0000

2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>
>   You need to ensure that the deivce given isn't degraded.  It's certainly
> possible to boot with a mirrored root with one device degraded.  If you
> choose
> that device for grub-setup, you may fail to write to it or you may succeed,
> but something else may prevent it from being accessible on boot.

I don't think this is the appropiate place for this kind of sanity
check.  Keep in
mind "grub-probe -t device" has many purposes, and for some of them (e.g.
determining the partmap) the ZFS status is irrelevant.

Another codepath (e.g. "grub-probe -t fs") includes this kind of functionality;
it verifies that the requested file will later be readable by GRUB (and IIRC
compares the result).  I think this kind of verification would be
suitable there,
but then, maybe the notion that GRUB can correctly read the file (regardless
on array degradation) is enough.

As for grub-setup, I haven't studied this use case, as I don't currently plan on
implementing it myself, at least not yet (I'm happy with filesystem-agnostic
grub-setup for now).

