Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9Wvo-0005I9-PO
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 04:59:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9Wve-0005Hn-K3
	for grub-devel@gnu.org; Wed, 14 Aug 2013 04:59:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9WvW-0007cM-1V
	for grub-devel@gnu.org; Wed, 14 Aug 2013 04:59:42 -0400
Received: from mail-ee0-x22e.google.com ([2a00:1450:4013:c00::22e]:47895)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9WvV-0007c7-SX
	for grub-devel@gnu.org; Wed, 14 Aug 2013 04:59:33 -0400
Received: by mail-ee0-f46.google.com with SMTP id c13so4653420eek.19
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 01:59:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=5ImxOCr5cry/jDu07BuQLUjbP9ULikAMsE16mncnegA=;
	b=lvlgqV6wKPKSDt+5aQNOkNiu4QdHlhtoWDFLfnM2GBfFSsYDZoSfxF3rok/eYOAoSf
	SOzOLU3IOpyKbgsYMQwtdlPBzQNIrvst41/IOUGse4+AAQT5+eXWOKvkg+K3WPBLciBd
	T0uFb0Yk2xnXVnWWPqwGHiSNNQvOQTogtShOwqTQoasSD7LRXCQr4hHE+9b5v3t+4iVw
	54LLv0sX6VOHiXonQYAW/wq0+PVUsRed/bn//oI8eno7/n7FPlpO37eojPyRLHWbhHNo
	QVRRIp5ZiaGQCpY0N+5jOjQ4+Kl1RARY8BQa3BrrZDSv89aACeEFT9Z5+nPjgg4ITiLh
	1CQg==
X-Received: by 10.14.183.2 with SMTP id p2mr13496562eem.44.1376470773067;
	Wed, 14 Aug 2013 01:59:33 -0700 (PDT)
Received: from [192.168.42.216] (51-227.197-178.cust.bluewin.ch.
	[178.197.227.51])
	by mx.google.com with ESMTPSA id a6sm61397487eei.10.2013.08.14.01.59.31
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 14 Aug 2013 01:59:32 -0700 (PDT)
Message-ID: <520B46EC.1000600@gmail.com>
Date: Wed, 14 Aug 2013 10:59:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: Ilya Bakulin <Ilya_Bakulin@genua.de>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: GRUB2 on OpenBSD 5.3-amd64: linking problem
References: <201308091537.37473.Ilya_Bakulin@genua.de>
	<520A9F30.6080901@gmail.com>
In-Reply-To: <520A9F30.6080901@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22e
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
X-List-Received-Date: Wed, 14 Aug 2013 08:59:51 -0000

On 13.08.2013 23:03, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 09.08.2013 15:37, Ilya Bakulin wrote:
>> Could you please help me to solve the linking problem?
>> What else do you need from me?
> Sounds like your gcc doesn't pass -m32 to linker. Try at configue stage
> set TARGET_LDFLAGS=-melf_i386
Sorry, I meant:
TARGET_LDFLAGS=-Wl,-melf_i386

