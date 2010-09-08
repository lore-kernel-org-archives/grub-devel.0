Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtNKC-0004hx-CA
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 12:16:40 -0400
Received: from [140.186.70.92] (port=48177 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtNK9-0004g3-D8
	for grub-devel@gnu.org; Wed, 08 Sep 2010 12:16:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <erikvdk@gmail.com>) id 1OtNK8-0001Yd-28
	for grub-devel@gnu.org; Wed, 08 Sep 2010 12:16:37 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:54436)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <erikvdk@gmail.com>) id 1OtNK7-0001V9-Ta
	for grub-devel@gnu.org; Wed, 08 Sep 2010 12:16:36 -0400
Received: by mail-ey0-f169.google.com with SMTP id 5so223557eyh.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 09:16:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=DZLz/WVuDtsoLXZh0zT2pznEbZ5NzhD03kB6plvAIPI=;
	b=aqhhigBbTkX+Mb6kCPBN0OftF0IZgT887N6/rca+7hTazSNfk5x8+RC7F+164Zw96G
	kWmd4qpqFfhJue+k0KZZXxA9pjT4/eBUdg+aEOPfwrcUr+xcF6EuMZce8UMdagaIsa0Z
	VRWqgvQuKS12umUJ6sW7a6jU+Xu77+QsohOrs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=MltrVdRVse458rUZ0MB0yVm+PaHmLgeECxzNnzG+AXgmSgfaIEaADj0OQvgPyAYfP/
	JJW0FNiRGnrpP6LPZiYs+Xj5ZB9Cxvzu8hFy6ny+yBnQNw/xS0hPJxGn51wKoXBvl0cn
	vGQgBPmW6P7FXttCQNtfa2pV29LVr0szaRf50=
Received: by 10.213.35.146 with SMTP id p18mr55454ebd.40.1283962594896;
	Wed, 08 Sep 2010 09:16:34 -0700 (PDT)
Received: from [192.168.1.6] (ip17-241-210-87.adsl2.static.versatel.nl
	[87.210.241.17])
	by mx.google.com with ESMTPS id z55sm294025eeh.3.2010.09.08.09.16.33
	(version=SSLv3 cipher=RC4-MD5); Wed, 08 Sep 2010 09:16:33 -0700 (PDT)
Message-ID: <4C87B6E2.2030804@gmail.com>
Date: Wed, 08 Sep 2010 18:16:34 +0200
From: Erik van der Kouwe <erikvdk@gmail.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; nl;
	rv:1.9.2.9) Gecko/20100825 Thunderbird/3.1.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTikLycgyywVtu5Zu0jSbBqXuat6Z_D0u8xqn2OJ_@mail.gmail.com>
	<4C87A8AE.8020805@gmail.com>
In-Reply-To: <4C87A8AE.8020805@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] grub-mkconfig patch for MINIX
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
X-List-Received-Date: Wed, 08 Sep 2010 16:16:38 -0000

Hi,

>> + multiboot /boot/image_latest
> is it always named like this? Is /boot never a mountpoint?

There are always two images in /boot: image_big which is the image that 
was installed and image_latest which is the last image that was compiled 
(or, on a fresh installation, equal to the former). There may be more 
images in the /boot/image directory, but their names are variable which 
is not convenient for GRUB.

The MINIX installation script only supports a configuration with three 
partitions: /, /home and /usr. Although theoretically it is possible for 
someone to hack together a different configuration, this is very 
unlikely and not a 'supported' set-up. It seems reasonable that in such 
a case the user also manually configure GRUB.

With kind regards,
Erik van der Kouwe

