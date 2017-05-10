Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8GW5-0004sa-PW
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 21:34:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1d8GW4-0004sK-25
	for grub-devel@gnu.org; Tue, 09 May 2017 21:34:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1d8GW3-0008Kc-Eg
	for grub-devel@gnu.org; Tue, 09 May 2017 21:34:12 -0400
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:32777)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fedora.dm0@gmail.com>)
	id 1d8GW3-0008Gg-9w
	for grub-devel@gnu.org; Tue, 09 May 2017 21:34:11 -0400
Received: by mail-oi0-x22e.google.com with SMTP id w10so20406908oif.0
	for <grub-devel@gnu.org>; Tue, 09 May 2017 18:34:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=g9hIk9LMdwwScse7TbGxA1FwwkifKPAzjeM1IWReDrI=;
	b=mEdF4OAjF7biBwKq8wPjtxIPlztsIcoI7H7cSH/LujimuBVhNBvyMzvOPFLrJ9UNrp
	fg+96+yYPJjR9RO1p1od2qcDCzZJiXLnJEB1nKA79WEJabZfeU9nh4RrVFF1Uiv0mfiF
	9J0f0j2IP8lD+irn6d9S0lB3wDal6rcJaVo4UtcUirMOOiLmewYcmbXK3njWU5gjBrFb
	zM0DQHtjz1ER+ZuCFODM8GEe4/PYjVve7AG6RZXk7M9MqReibsXYcJu1iXatz9zNgFk4
	HOOqv8LpD/1ZKnxzKouy7WkjScqdhevcqKKnCJdDVNpcQpWz8Ax8s0We6ea+iNUE/gZM
	i/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=g9hIk9LMdwwScse7TbGxA1FwwkifKPAzjeM1IWReDrI=;
	b=MI0ub1CjdqI0UmrXEjh+nSWJAfbqwH13UK+WmflGvCmfRj5Qsrk/avmumH6rNLdqXh
	MEAmmNtP/WFuHsU+FuSAtoL42cMAk6sY3glwhnLmGs7ZlqES0/4FpOrOxEYEJV7DiGKV
	ayBZ0I3ALLZXj/ZBLQJbi2mGam4tGQZ+6kzSzbAYbysyd0j4t13Lnur6w8lFYPzEgY/P
	ziIQwXIcvEIwvgSPCZGHUTpth3RgXwEvtaQAK0ImaNpF3F9pzkSj2wsWtDy3BZ+9i9P6
	chgTOZgMthjXkX9qKae1aOhVsY4WpkfE3s0Y3UG4psqgWo4kM00XV+OcMIbAuD713iQs
	NDiQ==
X-Gm-Message-State: AODbwcCgMdb6zTbczs0Df1R9ljdk5Ja6mOQ8/OEYWLBcFxEUf3x/Cmqb
	xW/OY8kessVCwc3wIxVMP227a+QgZg==
X-Received: by 10.202.237.82 with SMTP id l79mr1195650oih.121.1494380050310;
	Tue, 09 May 2017 18:34:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.157.9.102 with HTTP; Tue, 9 May 2017 18:34:09 -0700 (PDT)
In-Reply-To: <87wppcuv09.fsf@gmail.com>
References: <87wppcuv09.fsf@gmail.com>
From: David Michael <fedora.dm0@gmail.com>
Date: Tue, 9 May 2017 18:34:09 -0700
Message-ID: <CAEvUa7kOgPG6wCNNXCzF+XJX=XiXD0FxPH=xRYjF5MG=JnWdhw@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] Add a module for retrieving SMBIOS information
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 May 2017 01:34:12 -0000

Hi,

Bumping this thread, since it looks like new features are being
applied again, and the patch still seems to apply cleanly.  Is there
still interest in this module?  I didn't see any changes requested
with v6, but let me know if you'd like me to resend it (or the small
patch 1/2 for defining the UUID).

Thanks.

David

