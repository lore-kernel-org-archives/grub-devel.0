Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cUaWs-0001SE-1R
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2017 09:51:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46985)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cUaWq-0001RC-DY
	for grub-devel@gnu.org; Fri, 20 Jan 2017 09:51:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cUaWp-0007R3-59
	for grub-devel@gnu.org; Fri, 20 Jan 2017 09:51:00 -0500
Received: from mail-yw0-x242.google.com ([2607:f8b0:4002:c05::242]:35620)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cUaWo-0007Pe-W6
	for grub-devel@gnu.org; Fri, 20 Jan 2017 09:50:59 -0500
Received: by mail-yw0-x242.google.com with SMTP id 17so10862132ywk.2
	for <grub-devel@gnu.org>; Fri, 20 Jan 2017 06:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=4kfTnqUYkKM+Tu9R79GaRl5Y19mUvtueuoDaXMZPIF0=;
	b=oNcuCXLQxV5nZteiMRFsNlYCMgeKQKVibsFT91WI+/PANZh0vNGJAOBUA1e1S3qsKg
	YLzXvldFcyo7msGyiBCXg6pWbv3eyRGBuv/xAPi42n824iHG34CDqKGtktQMZGzntyp7
	YK5lZ4/lG+9UJ6wqqd9zRoCu0Ien+PVgnrHb7qhqQ/G0BXvGUBoAKpjnGL0Mhwq1IYk5
	5hoebovKy/Jwwq6RtISDz1z0ha66ZjBjceedkEISxyt+dE2ZyqDAuqRkiYWn8j7PVi38
	m/ydKgMuhdOz4dQFUJmG1nUz5D0yaOpib+Cb7NMJEARs9Ln6411VBF1XIa7jlz7QfW04
	4kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=4kfTnqUYkKM+Tu9R79GaRl5Y19mUvtueuoDaXMZPIF0=;
	b=a2MlcSG5nHetQGxp7lJaiKEGYPhe5zg8+QZMAzIH+nJpRS6uloZ7XyvrdngfhZPIm9
	DQUD1LdwWg8vtEIvnRA8j6usUi/XWXdo2j85d9hYJkkxBhSbmEg7/Btc16ImNTPCHDZ0
	Rhdw8Y3Z1yOWjUCSvLUfkBWADjugk8rVImJId+vQ+BLm4kMimnWfvKoVcfNyH1KRXf3N
	zCOpYeUX80+IvXMyXsCDeb+ST93fZwTWkWCBm+6SdCLsyhUk1dmhTx06h0BTl6J1g/LR
	x83CFsoxxrjzF4zFf7foGoZF7VQTEcIO0mBxe2E7KfyLIIhapFBzU2Y1fUSwd1n5+h2i
	xbxQ==
X-Gm-Message-State: AIkVDXJ73SMYrXZxdj8F9Z8cBlOCUofWilPMUqY/pb1+I7bhCIummbMIPloyP9RvWZChCqIFhukISdb7mhFTUw==
X-Received: by 10.55.135.197 with SMTP id j188mr12718268qkd.71.1484923856854; 
	Fri, 20 Jan 2017 06:50:56 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Fri, 20 Jan 2017 06:50:56 -0800 (PST)
In-Reply-To: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 20 Jan 2017 17:50:56 +0300
Message-ID: <CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ken Lin <ken.lin@hpe.com>, clayc@hpe.com, kengyu@hpe.com, ljk@hpe.com, 
	michael.ruan@hpe.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::242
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
X-List-Received-Date: Fri, 20 Jan 2017 14:51:01 -0000

On Fri, Jan 20, 2017 at 4:13 AM, Ken Lin <ken.lin@hpe.com> wrote:
> This RFC patchset is stacked on the previous HTTP boot patchset:
> https://lists.gnu.org/archive/html/grub-devel/2016-12/msg00088.html
> It re-uses some code from it, e.g. the DCHPACK
> with vendor_class_identifier=HTTPClient.
>
> Instead of implementing HTTP and HTTPS boot totally from software,
> UEFI firmware already defines APIs for HTTP(s).
> Please check UEFI spec. 2.5 and plus for the detail:
>
> 28.6 EFI HTTP Protocols
>

Without reviewing patches themselves - we usually prefer to rely on
firmware as little as possible. We already have HTTP support, so what
is missing in grub that requires what amounts to full
re-implementation? Cannot we rather fix our HTTP support instead? This
will automatically benefit all supported platforms, of which EFI is
just one.

> Then why two implementations? For older UEFI firmwares (UEFI 2.4 and older),
> the HTTP(s) APIs are not available. In the case,
> Grub can fall back to the software-based implementation.
> In the first patch of this patchset, grub-core/net/drivers/efi/efihttp.c:76 to 81
> is the code to query if the HTTP Protocol is supported by the UEFI firmware.
>
> This patchset was tested on QEMU+OVMF and it works flawlessly.
>
> The main goals of this RFC is to ask for opinions and suggestion to make
> the first patch modularized as much as possible.
> In the second patch, there is some codes related TCP re-transmission
> that need to pass by for the HTTP Boot to work.
>
> More details are described in the logs of each patch.
>
>
> Ken Lin (2):
>   net: add efihttp to do HTTP(S) Boot by UEFI HTTP Protocol
>   net: workaround to bypass corruption of the efihttp function pointer
>
>  grub-core/Makefile.core.def         |   1 +
>  grub-core/net/bootp.c               |   6 +
>  grub-core/net/drivers/efi/efihttp.c | 386 ++++++++++++++++++++++++++++++++++++
>  grub-core/net/drivers/efi/efinet.c  |   1 +
>  grub-core/net/net.c                 |  39 +++-
>  include/grub/efi/api.h              |  17 ++
>  include/grub/efi/http.h             | 221 +++++++++++++++++++++
>  include/grub/err.h                  |   3 +-
>  include/grub/net.h                  |   1 +
>  9 files changed, 672 insertions(+), 3 deletions(-)
>  create mode 100755 grub-core/net/drivers/efi/efihttp.c
>  create mode 100755 include/grub/efi/http.h
>
> --
> 2.7.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

