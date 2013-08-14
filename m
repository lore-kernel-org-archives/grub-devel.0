Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9bBK-0007wX-TF
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 09:32:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46463)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9bBB-0007oo-1a
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:32:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9bB2-0001Xd-LV
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:32:00 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:56931)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9bB2-0001XU-FM
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:31:52 -0400
Received: by mail-wi0-f177.google.com with SMTP id hq12so1945818wib.4
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 06:31:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=24MXMAqJyKCbthmuu/mdDFud/LHlCH1CjL/IYeFH4aQ=;
	b=te+SFFphRCY/pM5E4NLbow/dhzn1Sw+vS1renOaOhM31H3FnGuHwzJbYMjaYbSqDXL
	5AacgwMIwFs2KZh+9JGrDPy6iq4tGPocwXQWFgCPtxKgfkMQExGOS7941ntPgKido71c
	aQHbbwBn2OcJ2NRHPI5s50Xo5rvsvOVZ1q0uwQGl28+whDNRuxGIKht7xZby979DTwsZ
	jxeBd+cltuIFonFDK3rVIF/mLwq5dSc3eZydQWLYJ3uTsZLVIj72Nj5R5kPx5R67BS8X
	7RWpOTS7CPcxpH4CR8GIEBAzffo2uBE0rxuQ1MsEuq4JY+bhFpj/dVM4c4iDPmGtJrPy
	Ggkg==
X-Received: by 10.195.12.170 with SMTP id er10mr6668722wjd.5.1376487111807;
	Wed, 14 Aug 2013 06:31:51 -0700 (PDT)
Received: from [192.168.42.216] (223-226.197-178.cust.bluewin.ch.
	[178.197.226.223])
	by mx.google.com with ESMTPSA id z2sm3070180wiv.11.2013.08.14.06.31.50
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 14 Aug 2013 06:31:51 -0700 (PDT)
Message-ID: <520B86BB.20208@gmail.com>
Date: Wed, 14 Aug 2013 15:31:39 +0200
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
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Wed, 14 Aug 2013 13:32:09 -0000

On 14.08.2013 15:09, Ilya Bakulin wrote:
> ./lib/posix_wrap/sys/types.h:25: error: conflicting types for 'size_t'
> /usr/include/stddef.h:48: error: previous declaration of 'size_t' was here
> gmake[3]: *** [fs/squash4_module-squash4.o] Error 1
You need to modify following:
#ifndef __APPLE__
typedef grub_size_t size_t;
#else
#include <stddef.h>
#endif
to
#if !defined (__APPLE__) && !defined (__OPENBSD__)



