Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UykoR-0005FY-8A
	for mharc-grub-devel@gnu.org; Mon, 15 Jul 2013 11:35:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47794)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UykoL-0005FB-9Z
	for grub-devel@gnu.org; Mon, 15 Jul 2013 11:35:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UykoG-00086N-MT
	for grub-devel@gnu.org; Mon, 15 Jul 2013 11:35:37 -0400
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:49635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UykoG-000868-Eg
	for grub-devel@gnu.org; Mon, 15 Jul 2013 11:35:32 -0400
Received: by mail-ee0-f51.google.com with SMTP id e52so7575722eek.38
	for <grub-devel@gnu.org>; Mon, 15 Jul 2013 08:35:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=0L5nh3JmNUHuobv1WyiLioQoG77+QbmoTcmIzHWgdUA=;
	b=hHUdlfw9CLKs0GtddNnwa1rkjiffA+BhjJ6HzMMxndUcArzN8P50V7G9e9+RM4YYJD
	GEln7NRz/uCzjklVymJlMauJpC2sfKZQvUWHPxBbLvxHTeSVyzj6Mt30cwckzGKo1GkV
	LvOzCyvyNPHISzleqc6f9wC9nsKn/5Oyu5l4FR+Pqo7fV4CsQXLvGMUbT1Mw+XYiGMF3
	X1SWUDaxnmAj3Ksz2aASsQABS7lLO8PjNqZ6yd8DzpRq8zNi/MT0xt5kLMBMBNGk/2I7
	O+M4FBU3wLVpBlNrpme/L/bssyiQaJ3XFmt2cyiruDFSv+vXySiNTK2tu3srw5LM/qBv
	DJlA==
X-Received: by 10.15.54.67 with SMTP id s43mr59510795eew.133.1373902531174;
	Mon, 15 Jul 2013 08:35:31 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	ci50sm103448708eeb.12.2013.07.15.08.35.29 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 15 Jul 2013 08:35:30 -0700 (PDT)
Message-ID: <51E416C2.50902@gmail.com>
Date: Mon, 15 Jul 2013 17:35:30 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] [3/?] grub-core/gfxmenu/gui_list.c - some code cleaning
References: <8981891.3POqYUAcJJ@icedphoenix>
In-Reply-To: <8981891.3POqYUAcJJ@icedphoenix>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Mon, 15 Jul 2013 15:35:41 -0000

On 15.07.2013 15:31, Vladimir Testov wrote:
> First. The structure should be changed a little to apply the 4th patch and
> some of the following patches.
> Second. After applying the patch GRUB won't count some values during every
> redrawing of the boot menu.
> Third. For me, source code became a little more human-readable.
>
Attach Changelog entries.

