Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLU9d-0006v3-4Y
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2017 08:45:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45364)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<389JBWQUKCnAaXUtxUccUZS.QcaUfiP-RSjSZUbi.cfU@flex--matthewgarrett.bounces.google.com>)
	id 1dLIX9-0000d3-Ny
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<389JBWQUKCnAaXUtxUccUZS.QcaUfiP-RSjSZUbi.cfU@flex--matthewgarrett.bounces.google.com>)
	id 1dLIX9-0001HW-2G
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:11 -0400
Received: from mail-pf0-x249.google.com ([2607:f8b0:400e:c00::249]:36277)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<389JBWQUKCnAaXUtxUccUZS.QcaUfiP-RSjSZUbi.cfU@flex--matthewgarrett.bounces.google.com>)
	id 1dLIX8-0001Gy-RG
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:10 -0400
Received: by mail-pf0-x249.google.com with SMTP id b77so648424pfl.3
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 17:21:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:message-id:subject:from:to;
	bh=xJTqwyXSyrfu6ciAopoCj2d9ch5ZIzSMb909uMUFx8E=;
	b=HJgjbgGJDSfk/Ocqcory2KTRlD4oNzvAHF1nX8W5n/J/9I+KdB/vnq62jyzKQ9Az7Q
	3KThe0PkNWAKlJML4nzw9ynqTSwuKSl5lH0kcWAKpaL5sMJma6nS01MiqCkvtupuVjqK
	/yg836O7R79xu652akvER6AcJX5AiONGIoTh+oGrfy9gHC2qazvWNvDoZJ8mS21GVAlp
	qmm+sA8nPL79b2cDqBBujdXkertJHBokrBI+xFW/jiEPnQtlr93fcNiTpPlAnBpDyewI
	lQ618/eFV5RoPGaV/AGv0qLwpuYF8bvilIq+YJzdarjY0L82+9GgnSd/cGSIGVk8vzNS
	IvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=xJTqwyXSyrfu6ciAopoCj2d9ch5ZIzSMb909uMUFx8E=;
	b=EfD5bY7ZpfyEgURs5lX0WGmkAPoRQFf6i6cZ6sz8xMaCiMqnegFLW8VZQ/Q64ft2fe
	QpdE7g3A7i/VsdlA/+WkN3HPHPHZWcGK5AKg9jC3UIDGsU5pksZYy/Ok4N9l5TqV7UhE
	Iz9AnNmd+6ERT4RBYevLXLShe4NvaNd4T+CIRzj7TeBXgx5fIaZevz8T0B0xfczX+HlW
	fylVgL0LC2wAwVTCll6+5ALfRz8bpkFZi6s91tjeX9r6E/Vl4sHg7eeJrresAvp04CEf
	ZEQ1lmoI4WnEJVy+oRoRpFFIQb8zI92mVL0l+7o5ijxUr/B2Y40sohQzqTYFqWZNlW7y
	fADw==
X-Gm-Message-State: AKS2vOx8pbQacgQyM4ubRnC9O3kihl0jZ67QV7xDsJAGsTxdo50wzqo+
	hp+zl8uN5XHnB2Zf2a5DFI4ClsTa6InFq7nQf2Ryy9uKHSMhl31yn5JYXZ5598c4T9NzGlZEwjs
	r0i94vwKY
MIME-Version: 1.0
X-Received: by 10.99.170.73 with SMTP id x9mr1513398pgo.45.1497486067057; Wed,
	14 Jun 2017 17:21:07 -0700 (PDT)
Date: Wed, 14 Jun 2017 17:20:59 -0700
Message-Id: <20170615002102.123757-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.1.518.g3df882009-goog
Subject: Add TPM support
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::249
X-Mailman-Approved-At: Thu, 15 Jun 2017 08:45:40 -0400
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
X-List-Received-Date: Thu, 15 Jun 2017 00:21:12 -0000

Port the TPM code to use the verifiers framework. I'm only including UEFI
support since it's still unclear what the copyright situation is over the
BIOS code, and demand for BIOS support for this has somewhat tailed off
anyway.


