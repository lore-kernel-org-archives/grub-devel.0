Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g9ssd-000711-9X
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2018 10:20:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1g9ssZ-0006zr-Et
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:20:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1g9ssY-0004TS-QK
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:20:55 -0400
Received: from mail-io1-xd29.google.com ([2607:f8b0:4864:20::d29]:35516)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1g9ssY-0004TA-Hd
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:20:54 -0400
Received: by mail-io1-xd29.google.com with SMTP id w11-v6so1293287iob.2
	for <grub-devel@gnu.org>; Tue, 09 Oct 2018 07:20:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=gB7mfu9YZxvF0URFuCanuM1xhHclqaNC8CkoEzB1sdA=;
	b=CHdsoFgW+F1AXw/lr3y12vg6ho46Cb5EuMQzUZsfPD3xPTew+9v8yCv1IsEOPJw/yc
	gTbhEBO+Rxqb2njHjTAhL88Y99s6ORYBJdNFiMGVNT1XsuqWcgrZpCbkhvMvy7BkxqRw
	snwr2t+Ct3AUw6Z6NKCV01SLPD0G0yAhmQslTCGV9JpxEVwtBuV2lH+bbtz9dx2MpQyz
	+FzeYwW5XfMAMISVQDcc26ntogS8Fdr9rrxff75AbZYsBQ0WlsyuT/aoq7LNMMEDABxV
	wQ3vwq087qWKy8JRD9lPf7S/9XvFQaGEnPOB/c7lDJMSP5kvQTzQDIFHpgyxboqasWM4
	NsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=gB7mfu9YZxvF0URFuCanuM1xhHclqaNC8CkoEzB1sdA=;
	b=UugPcM0jtjEVJtBIigkPVQZrRF9HVwkjno3PcRU4ThXF/I9WtHgwHuWCcK2EmY/zrh
	42ETdeJED7GoTx28aUZjUTvd+7sL0LNcEUles6yxVPhgD/GUoG+vBqUZ2Nh/A/kp10Ed
	MoRkxg+YjBgnsKYzEDRmzMh5b8vrxtFio5n9FcdJXdic7J/zzfRe+CZn+2Vz3dz+HcJR
	edEvQdGfWG47bTi9cAwUeZNqDJOS6Imx0/hadTVmvF0KJXCHJzaIP7rte4+kRKztfF3Y
	Il7odbc8pq1Q9flA8b8nRRfI+lllNlzrlTchwSAt2X3h4DkiOao8ygdLbxljz9syyiDy
	W8DA==
X-Gm-Message-State: ABuFfog2+jZWD5yIeWFkLb/+yvjDg7DkG3PcxVLSy/LSNGccZAAqZyBW
	phFody975r7TQy/7t7CEvv6goxoGX9I0PEa0igUabFdy
X-Google-Smtp-Source: ACcGV63ySYzSBZPm+1vDr9kA93SAtFGsviUko9Os3CQV4/rpOGeVeUn11rXFjO5WhMOAaWPkBPQqUH6HBlW97FB+pBM=
X-Received: by 2002:a5e:850e:: with SMTP id
	i14-v6mr18442200ioj.162.1539094853656; 
	Tue, 09 Oct 2018 07:20:53 -0700 (PDT)
MIME-Version: 1.0
References: <1538559415-6233-1-git-send-email-daniel.kiper@oracle.com>
	<1538559415-6233-6-git-send-email-daniel.kiper@oracle.com>
	<0219c5b3-b3c8-3c27-d2d4-ed04dcec3507@oracle.com>
	<20181009141153.GF4472@olila.i.net-space.pl>
	<CAAZ5spAja2uPWuAHH_-ESnKS7RQwrH=Ysi_6Kc6k+0L_PJbO1w@mail.gmail.com>
In-Reply-To: <CAAZ5spAja2uPWuAHH_-ESnKS7RQwrH=Ysi_6Kc6k+0L_PJbO1w@mail.gmail.com>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Tue, 9 Oct 2018 16:20:41 +0200
Message-ID: <CAAZ5spD5gc2Yq1zQ3kRKUhkazjdVrjkbd2y0uwkiDF4EqDx5tA@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] verifiers: Rename verify module to pgp module
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Philipson <ross.philipson@oracle.com>, eric.snowberg@oracle.com,
	phcoder@gmail.com, 
	javierm@redhat.com, leif.lindholm@linaro.org, dpsmith.dev@gmail.com, 
	kanth.ghatraju@oracle.com, jonmccune@google.com, keng-yu.lin@hpe.com, 
	mjg59@srcf.ucam.org, philip.b.tricca@intel.com
Content-Type: multipart/alternative; boundary="0000000000000728be0577cc7227"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d29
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
X-List-Received-Date: Tue, 09 Oct 2018 14:20:57 -0000

--0000000000000728be0577cc7227
Content-Type: text/plain; charset="UTF-8"

That said maybe it's better for readability to do it in 2 patch, one for
moving the file and one for the renaming.

--0000000000000728be0577cc7227
Content-Type: text/html; charset="UTF-8"

<div dir="auto">That said maybe it&#39;s better for readability to do it in 2 patch, one for moving the file and one for the renaming.</div>

--0000000000000728be0577cc7227--

