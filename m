Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oev1y-0007JC-NY
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 15:14:06 -0400
Received: from [140.186.70.92] (port=57262 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oev1v-0007I1-5U
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:14:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oev1u-0007oW-55
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:14:03 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:49240)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oev1t-0007oK-Uf
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:14:02 -0400
Received: by wwd20 with SMTP id 20so7753417wwd.0
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 12:13:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=j8kIdSg+PrzShLllmXKcV0OWCihfCYkh/8REoldZ4fw=;
	b=pARVo+wxTeu7tfNR5zD2YtNkH5hY70dFsV1K9xj3ktH2oEcGEF+3SjJ8RYUeOUm73t
	6pyLkOkaKlsvAwHWxu4ppU4+MjmX00rCWbsGhqRqI2zIYyWkON/Di2Dd5ixB0IWr2n5t
	8mj6oRe8FYst4hRlAqaNN6Eb21RqebXZyWNns=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=lPCVo1fI3soK2+zbils5iAWCU05Uvt42nM78jT5FChwdsghqTVPXSYMNyYvEGvvxSc
	yY9qpO5bmYW6aV6/CKfgIGqWh7N9lozMlajroAtwsEGAgqaEslqJisCYu2dN9jdHfHGR
	fGzHK7t5r/nvfRvmcZ0BQHPugM/Zj+3C2O4rU=
MIME-Version: 1.0
Received: by 10.216.177.193 with SMTP id d43mr2131482wem.34.1280517239605; 
	Fri, 30 Jul 2010 12:13:59 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 30 Jul 2010 12:13:59 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
Date: Fri, 30 Jul 2010 21:13:59 +0200
X-Google-Sender-Auth: Lywjjk1h4nfCYwh-APJ041-lXls
Message-ID: <AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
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
X-List-Received-Date: Fri, 30 Jul 2010 19:14:04 -0000

2010/7/29, Seth Goldberg <seth.goldberg@oracle.com>:
>
>   This code will not handle a mirrored root pool.  See the Solaris
> implementation of vdev_get_physpaths() and zpool_get_config_physpath().

Thanks for the pointer.  I avoid reading libzfs source, but looking at the dump
from nvlist_print(), the problem seems obvious.  I'll adjust it to
support a second
layer.

