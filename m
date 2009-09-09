Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlNpf-00049R-9v
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlNpc-00048K-EB
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlNpT-00044u-Jm
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:30 -0400
Received: from [199.232.76.173] (port=54395 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlNpT-00044p-Bl
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:23 -0400
Received: from qw-out-1920.google.com ([74.125.92.148]:8896)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lars.curator@gmail.com>) id 1MlNpS-0002qM-JG
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:22 -0400
Received: by qw-out-1920.google.com with SMTP id 5so1481812qwf.24
	for <grub-devel@gnu.org>; Wed, 09 Sep 2009 07:07:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type
	:content-transfer-encoding;
	bh=NNK7qxMR06ShfNwp0oyZID3a+XONjqfiWqJz4ht+vWs=;
	b=X9E2EQgVTbVZDjySHGcXTfs3ljCrOtvLNpYw31KB/8faWhuDGx8bhAzag+cqgx9s5b
	rRN/BbGZOdKm7bT9q+uOmvKEHkMD9z2v2hLU+7pDwhzGZ1ozQRoKqGu+yTF5qZKoddZm
	gY4QPTFHEf+EW97P2Px5YtcZebZlwjNWVQeUY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type:content-transfer-encoding;
	b=xpYhOh6E05HksIsJtKHy2jHvU6zRbn4vv3lR/tgl9+hUx0g4IMBRWHp7X6fGrvpswI
	4/jdDinFQB6aWoEg0XmUpR91yquk36rYGoF8bgFCsllwycsSl0XE5B17/IC6SFms2UBI
	B10FWQv54tfFss903XA39GOUAq52URqQX3ShU=
Received: by 10.224.71.233 with SMTP id i41mr182459qaj.89.1252505235986;
	Wed, 09 Sep 2009 07:07:15 -0700 (PDT)
Received: from ?192.168.0.101? (dsl-roibrasgw1-fe81fb00-228.dhcp.inet.fi
	[84.251.129.228])
	by mx.google.com with ESMTPS id 6sm2132qwk.11.2009.09.09.07.07.14
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Sep 2009 07:07:15 -0700 (PDT)
Message-ID: <4AA7B690.20909@gmail.com>
Date: Wed, 09 Sep 2009 17:07:12 +0300
From: Lars Nooden <lars.curator@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090707)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: PXEgrub development on grub2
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
X-List-Received-Date: Wed, 09 Sep 2009 14:07:32 -0000

I see that all new work is on Grub2.  What timeline is there for
bringing the pxegrub functionality forward to grub2 from legacy grub?

Regards
-Lars


