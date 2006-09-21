Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQEBJ-0005Hq-UF
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2006 22:20:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQEBI-0005HH-0Y
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:20:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQEBG-0005GV-Qz
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:20:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQEBG-0005GE-CS
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:20:50 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GQEEg-0003aQ-0y
	for grub-devel@gnu.org; Wed, 20 Sep 2006 22:24:22 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 2AE133CBF63E5
	for <grub-devel@gnu.org>; Thu, 21 Sep 2006 06:19:32 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id BD8F33CBF63E3
	for <grub-devel@gnu.org>; Thu, 21 Sep 2006 06:19:31 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 21 Sep 2006 03:57:45 +0200
User-Agent: KMail/1.8.2
References: <20060917210823.GA22994@khazad.dyndns.org>
In-Reply-To: <20060917210823.GA22994@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200609210357.45700.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.240294, version=0.17.2
Subject: Re: [PATCH] Linux I2O devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Sep 2006 02:20:52 -0000

On Sunday 17 September 2006 23:08, Robert Millan wrote:
> Support for Linux I2O devices (imported from GRUB Legacy).
>
> 2006-09-17  Robert Millan  <rmh@aybabtu.com>
>
> 	Import from GRUB Legacy (lib/device.c):
> 	* util/i386/pc/grub-mkdevicemap.c (get_i2o_disk_name): New function.
> 	(init_device_map) [__linux__]: Add support for I2O devices.

That looks okay to me. Thanks.

Okuji


