Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk7b0-0004ID-5Z
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 05:34:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37721)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1Zhlxp-0003pK-TF
	for grub-devel@gnu.org; Thu, 01 Oct 2015 18:04:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1Zhlxp-0007bk-6k
	for grub-devel@gnu.org; Thu, 01 Oct 2015 18:04:33 -0400
Received: from mail-vk0-x233.google.com ([2607:f8b0:400c:c05::233]:36095)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1Zhlxp-0007bA-2l
	for grub-devel@gnu.org; Thu, 01 Oct 2015 18:04:33 -0400
Received: by vkfp126 with SMTP id p126so49415568vkf.3
	for <grub-devel@gnu.org>; Thu, 01 Oct 2015 15:04:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=shuduzjlFac+7rhWdWR7Y/FsfBqZ/SoRkppCgJfYVqY=;
	b=wO08S5zjLPj/d5zeGY+Lt9dxsWu+H291DQbqZ4clJ0eGcPXaYZyx5Dp+8ZfiCcDt8/
	NvJwLSh0sIXBNMKZmgitmtJTDeAvogIlwSVsEUT7MiDMwTkURdLy0Hl25R9HM3uqr6u0
	oBNV/INxahiWp59WYyUjolZAqPplFZCcbq48W3N1IjEDDyUX1Zdiw8vVGH9ZLBePlB2J
	iZ1jY+FFpH3q3wslfyYSq58qdOVETJDuv9kf3VZgdrm+VuJI259YtorvDwdPDdiT3QW/
	hyeD9rTUT5SMH8Vb6XUV2UxUGdNZPxU0py4skzp3CJbgrJSTULxfFMcrjUCmlN+7pFbx
	QGLg==
MIME-Version: 1.0
X-Received: by 10.31.54.134 with SMTP id d128mr7657081vka.154.1443737072396;
	Thu, 01 Oct 2015 15:04:32 -0700 (PDT)
Sender: yhlu.kernel@gmail.com
Received: by 10.103.45.72 with HTTP; Thu, 1 Oct 2015 15:04:32 -0700 (PDT)
In-Reply-To: <560D7328.5050009@gmail.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com> <560D7328.5050009@gmail.com>
Date: Thu, 1 Oct 2015 15:04:32 -0700
X-Google-Sender-Auth: 5Gtw1qWRIFV8KhBdDKBrZJlKCYw
Message-ID: <CAE9FiQX+rK8+m5NiLuLQkaw41mGr-_-E1NWFVDjNGi9_ZU7rjQ@mail.gmail.com>
Subject: Re: [grub PATCH] efinet: disable MNP background polling
From: Yinghai Lu <yinghai@kernel.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::233
Cc: glin@suse.com, HATAYAMA Daisuke <d.hatayama@jp.fujitsu.com>,
	Laszlo Ersek <lersek@redhat.com>, edk2-devel-01 <edk2-devel@ml01.01.org>,
	Mark Salter <msalter@redhat.com>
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
X-List-Received-Date: Thu, 01 Oct 2015 22:04:34 -0000

On Thu, Oct 1, 2015 at 10:53 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> Hatayama-san, would you consider implementing MNP-based driver for GRUB?
> Having at least proof of concept available for testing would be good.

There is one solaris grub2 that does support MNP.

Thanks

Yinghai

