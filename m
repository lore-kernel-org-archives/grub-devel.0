Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1alcz3-0001mM-OA
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2016 09:50:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41179)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alcyy-0001eK-G6
	for grub-devel@gnu.org; Thu, 31 Mar 2016 09:50:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alcyx-0003IF-Dm
	for grub-devel@gnu.org; Thu, 31 Mar 2016 09:49:56 -0400
Received: from mail-ig0-x232.google.com ([2607:f8b0:4001:c05::232]:34852)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1alcyx-0003I9-90
	for grub-devel@gnu.org; Thu, 31 Mar 2016 09:49:55 -0400
Received: by mail-ig0-x232.google.com with SMTP id cl4so126674463igb.0
	for <grub-devel@gnu.org>; Thu, 31 Mar 2016 06:49:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=xI8hQDcv3w8DRQBbfor4I7/Js8UPQU/ffx5M4hAoj4g=;
	b=nTYVkxCfnFdWQujZkkhLQAGEz3uBX7HDY9A0fu/q68eZO+T0dFCko3zhWvHDO7Ps4o
	0LWKsPtuqNL/PsplcsQAWY1qFZVIVpIFbuHcmB5ay8azUR+/ljeOZoWvps7jcB0GkIqG
	EHadhM3Dpaf/xVnVTGP7U2CP44Yp5Pb9aoNOtwvx/G2VpePS36XnEXPX0sLFaL5kiq2x
	Iq9UuSbbu4Dlxnf21kuThvLsNMbvKCSeQ4V2EsSsjRhEtEQHPhxVKJLM15kZ/o1RjtSO
	gP5UB/sGS5aQXnWlVEJwT1VdGWHqs+n6zsqKNGhD9Yqx/tXiGaNX5pSkn9oZzmibtyRP
	XA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=xI8hQDcv3w8DRQBbfor4I7/Js8UPQU/ffx5M4hAoj4g=;
	b=gIwDBHDqQSmVL+Qy0ValgLc8ame9hKt/noz/9T1pC3oV92mHeVzOqBPsOR8Lz57z3Y
	OpIcF7NC88cZQdaCiQae3u/33QVbn8MvszR9DKwelpzcZjD/BmiegK+c1pZLAZoZcsQd
	ywr6X6vYo/TBbKDZhagpIfmbE9cDu5XZMVw2m4DAS21CsE7KRKSZJrZdrFMd9S75JHos
	NHD0ZFJGct6CWAR//SZWk41iLk02jAa3sIXfYv4MHNyh6/RI7b3OMQbRNjcMmGOhmOiP
	S0wIvd81ezUqt6MFmcZoUIx1/iD2LPm0O6Qk9ivtv15rYM65QEMs58Sr5MPdqXkJQDNe
	0+7A==
X-Gm-Message-State: AD7BkJL64fiXxwvUGcPLpPP8qH8bjPwvN3IkQjU8Od4gpCYF4Zpnu3tkUN97N77LjqWZW1omlnk7NtLKCE5jmg==
MIME-Version: 1.0
X-Received: by 10.50.79.167 with SMTP id k7mr27310003igx.27.1459432194346;
	Thu, 31 Mar 2016 06:49:54 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 31 Mar 2016 06:49:54 -0700 (PDT)
In-Reply-To: <20160331082819.GA24183@gmail.com>
References: <20160331082819.GA24183@gmail.com>
Date: Thu, 31 Mar 2016 16:49:54 +0300
Message-ID: <CAA91j0V5XzGtZghrnSSE2Nk7kHiUFG-0M27iVWux9ypCO_XPyg@mail.gmail.com>
Subject: Re: missing arguments for script functions
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::232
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
X-List-Received-Date: Thu, 31 Mar 2016 13:50:00 -0000

On Thu, Mar 31, 2016 at 11:28 AM, Olaf Hering <olaf@aepfle.de> wrote:
> Is this supposed to work?
>
> function f() {

This gives syntax error to me. But

function f {
echo $1
}

works.

>   set x="$1"
>   set y="$2"
>
>   echo "${x} ${y}"
> }
>
> f "a" "b"
> f "c" "d"
>
> In my testing the positional arguments are not provided to f().
> At least when the code above is loaded via 'configfile "${var}"'.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

