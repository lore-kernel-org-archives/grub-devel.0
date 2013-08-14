Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9b8R-0006Cp-Q0
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 09:29:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9b8I-0006Cd-DJ
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:29:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9b8A-0000ON-0D
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:29:02 -0400
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:60462)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9b89-0000N2-OP
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:28:53 -0400
Received: by mail-ea0-f172.google.com with SMTP id r16so4873097ead.3
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 06:28:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=OUj/qtXbDgWMlSiXMj7UOuxQRwfo90M30Yu0eKMcc+M=;
	b=N1WtSsDqSCn01YC+melzpn3FpakUBErvD2sEbDNFCikBT7Qwi6bIKpM6SmbNzVq9Wr
	Oza0AzQ7YSwjKF0e/mrKsh4fPynwBUymVuczcsG3nWFHbQlQB5gxvzUUoX0isI+YNiq0
	+YluYDxPzqj6BsABeU+g/aQ3GZcwUxykrG6B+Vg9xEAvkoqXf+vBDmWW6T9OhA1kYH9b
	l2q5tQ+4K2lI/EJCYKnXuVPyFSynmiRtaHg9PkuiFojunUbJTFikDEZEuXYFDISaQIKs
	sh7Ibo4LrvyNI2RRaB9rDGPwuWnJRahS5MB8pu6P/rfkJXxSE/V+HcIYodNU34yLc4g+
	SNDQ==
X-Received: by 10.15.63.75 with SMTP id l51mr12304586eex.32.1376486923303;
	Wed, 14 Aug 2013 06:28:43 -0700 (PDT)
Received: from [192.168.42.216] (223-226.197-178.cust.bluewin.ch.
	[178.197.226.223])
	by mx.google.com with ESMTPSA id a1sm75164643eem.1.2013.08.14.06.28.41
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 14 Aug 2013 06:28:42 -0700 (PDT)
Message-ID: <520B85DE.9020900@gmail.com>
Date: Wed, 14 Aug 2013 15:27:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: Ilya Bakulin <Ilya_Bakulin@genua.de>
Subject: Re: GRUB2 on OpenBSD 5.3-amd64: linking problem
References: <201308091537.37473.Ilya_Bakulin@genua.de>
	<520A9F30.6080901@gmail.com> <520B46EC.1000600@gmail.com>
	<201308141509.16841.Ilya_Bakulin@genua.de>
In-Reply-To: <201308141509.16841.Ilya_Bakulin@genua.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 14 Aug 2013 13:29:10 -0000

On 14.08.2013 15:09, Ilya Bakulin wrote:
>
> So for proper compilation I_have_  to pass -ftrampolines in both CFLAGS and
> TARGET_CFLAGS.
Please use latest bzr version.

