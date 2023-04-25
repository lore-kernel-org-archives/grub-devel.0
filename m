Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1prKEp-0006TB-RX
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1prKEi-0006Px-W0
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1prKEf-0005rv-CD
 for grub-devel@gnu.org; Tue, 25 Apr 2023 11:05:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1682435136;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=t8pcff44TvYXJM9Zj33d6AsIeYIAG6NpzGQrUbiIJkk=;
 b=TEEB0W8ZBC66qYMMVv4Ni8ZvquqDDWMkB3Ovd/861KNjy5A7va3DVnEgiBeEaIxJln7I8A
 MY6hIT+Z5i88ULZN+iHvnDwYom1uBF5/U5zX4IFHbRDc0wfEqWOHl+pMmGuwcIe/JT0vfU
 FWpK+/PmfAL08L6436RZrcW06rreoeo=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-258-BIskqEVDMR6euMIGParEIA-1; Tue, 25 Apr 2023 11:05:34 -0400
X-MC-Unique: BIskqEVDMR6euMIGParEIA-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.rdu2.redhat.com
 [10.11.54.2])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id F24261C01B3A;
 Tue, 25 Apr 2023 15:05:33 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.9.210])
 by smtp.corp.redhat.com (Postfix) with ESMTP id A851540C6E67;
 Tue, 25 Apr 2023 15:05:33 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
	dkiper@net-space.pl
Subject: [PATCH v5 00/20] UEFI networking support including ipv6 + dhcpv6
Date: Tue, 25 Apr 2023 11:05:11 -0400
Message-Id: <20230425150531.330881-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.2
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.171,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Apr 2023 15:05:47 -0000

This series is an omnibus of changes we carry for networking that has
accumulated since at least 2015.  While most of it did not receive review when
previously posted, one did, so I'm using that as an excuse to call this v4.

At the start, this includes a proposed revert of
ac8a37dda0eabdd80506bebe4fb9a5a9fd227935 ("net/http: Allow use of non-standard
TCP/IP ports").  In 2016, a different approach to this more in keeping with
the way port numbers are typically specified was posted on-list:
https://lists.gnu.org/archive/html/grub-devel/2016-04/msg00071.html [1]

At least Debian, Red Hat, SUSE, and Ubuntu have carried it since then, which
means that code in the wild expects this syntax, not the other syntax.
(Others may have as well - I didn't do an exhaustive check - but hopefully
that's enough to convey the point.)

At this point, the division of code between patches is mostly organic.  I've
folded bugfixes into their original commits and moved a few other things
around, so while this doesn't exactly match the division in the rhboot tree,
it does match the code.  At this version, the only code differences are style
adjustments and rebasing around the vlan changes that merged since 2.06.

Changes since last version are to address review from dkiper.  Notably, docs
have been added to the bracketed ipv6 commit, and a new commit has been added
for the grub_netbuff_put() error check.

Be well,
--Robbie

Ian Page Hands (1):
  efinet: Add DHCP proxy support

Javier Martinez Canillas (3):
  efi/http: Enclose literal IPv6 addresses in square brackets
  http: Prepend prefix when the HTTP path is relative
  normal/main: Discover the device to read the config from as a fallback

Mark Salter (1):
  use fw_path prefix when fallback searching for grub config

Michael Chang (6):
  efinet: add structures for PXE messages
  grub.texi: Add net_bootp6 doumentation
  bootp: Process DHCPACK packet during HTTP Boot
  efinet Configure network from UEFI device path
  efinet: set DNS server from UEFI protocol
  Support UEFI networking protocols

Paulo Flabiano Smorigo (1):
  Add fw_path variable to detect config file on efi

Peter Jones (4):
  efinet + bootp: add net_bootp6 command supporting dhcpv6
  efinet: also use the firmware acceleration for http
  efi/http: match protocol+hostname of boot url in root_url
  Try mac/guid/etc before grub.cfg on tftp config files

Robbie Harwood (3):
  Revert "net/http: Allow use of non-standard TCP/IP ports"
  net: read bracketed ipv6 addrs and port numbers
  net/http: check result of grub_netbuff_put() in http_receive()

Stephen Benjamin (1):
  Prepend prefix when HTTP path is relative

 docs/grub.texi                     |   54 +-
 grub-core/Makefile.core.def        |   12 +
 grub-core/io/bufio.c               |    2 +-
 grub-core/kern/efi/efi.c           |   96 +-
 grub-core/kern/ieee1275/init.c     |   28 +-
 grub-core/kern/main.c              |   22 +-
 grub-core/net/bootp.c              |  965 ++++++++++++++++++-
 grub-core/net/drivers/efi/efinet.c |  521 +++++++++-
 grub-core/net/efi/dhcp.c           |  357 +++++++
 grub-core/net/efi/efi_netfs.c      |   57 ++
 grub-core/net/efi/http.c           |  490 ++++++++++
 grub-core/net/efi/ip4_config.c     |  417 ++++++++
 grub-core/net/efi/ip6_config.c     |  423 +++++++++
 grub-core/net/efi/net.c            | 1416 ++++++++++++++++++++++++++++
 grub-core/net/efi/pxe.c            |  354 +++++++
 grub-core/net/http.c               |   73 +-
 grub-core/net/ip.c                 |   39 +
 grub-core/net/net.c                |  225 ++++-
 grub-core/net/tftp.c               |    9 +-
 grub-core/normal/main.c            |  149 ++-
 include/grub/efi/api.h             |  398 +++++++-
 include/grub/efi/dhcp.h            |  347 +++++++
 include/grub/efi/http.h            |  215 +++++
 include/grub/net.h                 |   81 ++
 include/grub/net/efi.h             |  144 +++
 util/grub-mknetdir.c               |   23 +-
 26 files changed, 6731 insertions(+), 186 deletions(-)
 create mode 100644 grub-core/net/efi/dhcp.c
 create mode 100644 grub-core/net/efi/efi_netfs.c
 create mode 100644 grub-core/net/efi/http.c
 create mode 100644 grub-core/net/efi/ip4_config.c
 create mode 100644 grub-core/net/efi/ip6_config.c
 create mode 100644 grub-core/net/efi/net.c
 create mode 100644 grub-core/net/efi/pxe.c
 create mode 100644 include/grub/efi/dhcp.h
 create mode 100644 include/grub/efi/http.h
 create mode 100644 include/grub/net/efi.h

-- 
2.40.0


