Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YY4HG-00065F-Lw
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2015 23:04:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58369)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YY4HE-000655-Av
	for grub-devel@gnu.org; Tue, 17 Mar 2015 23:04:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YY4HD-0007Un-4X
	for grub-devel@gnu.org; Tue, 17 Mar 2015 23:04:12 -0400
Received: from mail-pd0-x236.google.com ([2607:f8b0:400e:c02::236]:33572)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YY4HC-0007UD-UA
	for grub-devel@gnu.org; Tue, 17 Mar 2015 23:04:11 -0400
Received: by pdnc3 with SMTP id c3so28660523pdn.0
	for <grub-devel@gnu.org>; Tue, 17 Mar 2015 20:04:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=1TLwTVKBe+XehHi7u4n0+IyOn/sXn5ue8B1G6dzzgn4=;
	b=USq4DIgl1BI7iHu1C3nxErXrZENJEtpY83qO/pV2cZTGMTx7bL3SWjOTKzJhIYZLLe
	knkW/vhYcp7KstpAVCOu3QsL3Upy5JSnA2sOXa8cx9ASei1aUTywVe+65NCnJELvLEcw
	7nUL7NHsjw3hUT9O14h+VtTLgC1KZwj8sIVCp+FqJ7vmnR8aPaJ7kVGFeTFKUu0OZ/j5
	BdcPGey7g2GhTBKheoAMcOpIcwgMKlJexd/ji+kmG8kMEaHNJtWl2WmmZfjbjCef8Y7u
	OesFRcj4SH6QXSedy+5qebKN/NTuXuE5Fy1X7Fh5dweXFiaZAcaNIpusu9kULgj78C75
	SLmg==
MIME-Version: 1.0
X-Received: by 10.70.26.100 with SMTP id k4mr156773571pdg.125.1426647849352;
	Tue, 17 Mar 2015 20:04:09 -0700 (PDT)
Received: by 10.70.132.97 with HTTP; Tue, 17 Mar 2015 20:04:09 -0700 (PDT)
In-Reply-To: <DM2PR05MB975ECB7051E086B3A1A86C5B4020@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87wq3s5j49.fsf@gmail.com> <20150211143400.7e52be2a@opensuse.site>
	<CAEvUa7mt4jc9Xj7WW2kUje2QWTD0XgJcLXGM_+-gQTAqpur8Mg@mail.gmail.com>
	<DM2PR05MB975ECB7051E086B3A1A86C5B4020@DM2PR05MB975.namprd05.prod.outlook.com>
Date: Tue, 17 Mar 2015 23:04:09 -0400
Message-ID: <CAEvUa7k2OkkpSrKLiSv_F-xLPrfayf3mT=H+=KMycqrsTF0isA@mail.gmail.com>
Subject: Re: [PATCH v2] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: Rajat Jain <rajatjain@juniper.net>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c02::236
Cc: Prarit Bhargava <prarit@redhat.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>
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
X-List-Received-Date: Wed, 18 Mar 2015 03:04:13 -0000

On Mon, Mar 16, 2015 at 2:26 PM, Rajat Jain <rajatjain@juniper.net> wrote:
> Hello,
>
> Just wanted to check on the status of this patch. Has it been accepted / merged?

No, sorry, I lost track of it.  There are still a few points I need to
change from Andrei's review before sending a new revision.

David

