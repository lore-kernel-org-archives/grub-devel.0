Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLlF5-0007My-0a
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2010 18:56:27 -0400
Received: from [140.186.70.92] (port=60560 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLlF2-0007Mn-06
	for grub-devel@gnu.org; Mon, 07 Jun 2010 18:56:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OLlEx-0005SV-2S
	for grub-devel@gnu.org; Mon, 07 Jun 2010 18:56:23 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:44986)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OLlEw-0005SN-Up
	for grub-devel@gnu.org; Mon, 07 Jun 2010 18:56:19 -0400
Received: by wyb42 with SMTP id 42so2152900wyb.0
	for <grub-devel@gnu.org>; Mon, 07 Jun 2010 15:56:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=zk0gZDuSApXi3oj4nUp08BNQKaMzVYKZVBdnGGtRdwI=;
	b=xRwibSu8g2T4MLlHK/UoK3SbR6uSgk+DUIQn5/YAABLmdZhN5aFPLGc6OXs/TNcDyj
	MeXnpVxnCY3T7b3IXGJdkezFz4yOmBw5QD4HBUkxR8K9ohfWkLRn4YesYY6eSArms1OT
	dPW30u+8wZL2ESUD46f/lyxJ8tHvH/upGDpSM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=lP4GTpymtQEJHiyJ+02d1V//qt+wJOTX7dvESAv7RococmYfNX8N0jBFwlLhQD+Aa8
	nX3MkiNMQ1nG/1J+U6/enPj47RNwm/jxaKSFZx0/gvgeegappZk6bIGdQoHlCGIAiim1
	u1OmSm4A+bjzi3dxNH0eZJfaE+SlhZJ1B8BQo=
Received: by 10.227.143.198 with SMTP id w6mr81948wbu.34.1275951377443;
	Mon, 07 Jun 2010 15:56:17 -0700 (PDT)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id u36sm41426106wbv.6.2010.06.07.15.56.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Jun 2010 15:56:17 -0700 (PDT)
Message-ID: <4C0D7912.6030004@gmail.com>
Date: Tue, 08 Jun 2010 00:56:18 +0200
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4C083DF0.6080508@gmail.com> <4C0D61C3.6070705@gmail.com>
In-Reply-To: <4C0D61C3.6070705@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File name transformations (split into 7 diffs)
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
X-List-Received-Date: Mon, 07 Jun 2010 22:56:25 -0000

On 06/07/2010 11:16 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Regarding file-name-transformations_1.diff:
> phcoder@debian.bg45.phnet:~$ /usr/local/bin/grub-mkfont --help
> Usage: /usr/local/bin/grub-mkfont [OPTIONS] FONT_FILES
>
> So I would prefer not to use basename for uniformity. Otherwise patch 1
> is ok.

For the record:

As discussed on irc, we will keep the basename since otherwise we would
get, for scripts:

$ grub-reboot -h
Usage: /usr/local/sbin/grub-reboot [OPTION] entry

whereas:

$ grub-probe -h
Usage: grub-probe [OPTION]... [PATH|DEVICE]

Grégoire

