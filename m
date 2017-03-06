Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ckpAj-0007OJ-Ba
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2017 04:43:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1ckpAh-0007OC-3L
	for grub-devel@gnu.org; Mon, 06 Mar 2017 04:43:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1ckpAf-0002GS-RF
	for grub-devel@gnu.org; Mon, 06 Mar 2017 04:43:15 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:35921)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1ckpAf-0002GK-Kx
	for grub-devel@gnu.org; Mon, 06 Mar 2017 04:43:13 -0500
Received: by mail-wm0-x231.google.com with SMTP id n11so58959073wma.1
	for <grub-devel@gnu.org>; Mon, 06 Mar 2017 01:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=Lcxvy+zSXjvRM1HnGaKx131O/VgX6tGWi1Q3rNvuqus=;
	b=sQyX+2PB8PGElNx5H9Uw1NhX2kiGyBODe1qiaK5+g0mpUlnTb5qb3wo/tRIh6U0LaZ
	DCT/hAyRHgU0lXUSEMcQguJiIJO94yTuLVSTf+WtJqLxYb1A6ljCIeFHgV0PPDRiRcUB
	cbV9qUAT97/UxXa/FpIVm9F2NB4DLrYO1GNPdU/GpCZ3Xq8Q1RP7rDNirYZsr86EK0aQ
	JK9jMykgMDP+ZrpWESVDeJZNXoDFW8sD2MbyST/SHEG0f3wtT2dEnddO/bv+xjxhKl1c
	Unpg8lZwnX7bS3DdJ89w36tOv8EIkCB3gwRa9b88zHcKqpLZi4qmfu7R7iAvNrIztj8I
	4TjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=Lcxvy+zSXjvRM1HnGaKx131O/VgX6tGWi1Q3rNvuqus=;
	b=XzJ7zQHPH3zkOMdTneFAZ89BhRsN2toLE1NW8R3muO+eXPMdEttc04qfZ8uXcjhA2B
	tVQqWnTBVVqqdkg/tfmA4x/+9zVp0PSUU2FmKNvqoGUkqWF7HxfZlD3Rk5zE4OToL4Ox
	1ZVHed57xKsZBSojjiojtgNup1DxxJLiYVu7t+6Dm1fLwa+0XAPrypKhiYxgZGbpb6dl
	gYoGX+dd8tyc7qhWOGK1N30fEkceWMsMol3z8xSQW2kx+VTgD7t0qY7rr6CX9Y/Moo5x
	vUOMiLjIjUEhtAqSFsUBgz2gnnXfWBRSp61yIL5itzS5tHgoJSjwAOdzWL14F856nFYJ
	UaRA==
X-Gm-Message-State: AMke39m8QwgEJt5lNK5OSWMllZYt8D6eCDVohzMHA368uPVLgqidxdJTyhuW10zDdX3X8ZNq9A3i6rqbZAJvMg==
X-Received: by 10.28.238.66 with SMTP id m63mr12727911wmh.121.1488793392523;
	Mon, 06 Mar 2017 01:43:12 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.134.114 with HTTP; Mon, 6 Mar 2017 01:43:11 -0800 (PST)
In-Reply-To: <CAOifn+3=-xcd1wDPoxkEPfHOTHne=_a7UA8R1qjvJRpgNGZgLg@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
	<CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
	<CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
	<CAEYzJUFhKtPqVUL=CYf=zxro-YKgWPgULoaTDHqg2siq+YBNGA@mail.gmail.com>
	<CAOifn+3=-xcd1wDPoxkEPfHOTHne=_a7UA8R1qjvJRpgNGZgLg@mail.gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Mon, 6 Mar 2017 10:43:11 +0100
Message-ID: <CAEYzJUHqEynNPatwXm79zHw13VcrwsHNxq6dYZOEhBijD1tTSw@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: Gailu Singh <gailu96@gmail.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 06 Mar 2017 09:43:16 -0000

On 5 March 2017 at 18:22, Gailu Singh <gailu96@gmail.com> wrote:
> git clone https://github.com/bjornfor/grub/
> git checkout add-coreboot-xhci-driver-2nd-attempt-v2
> ./autogen.sh
> ./configure --with-platform=3Dcoreboot
> make
> ------------------
>
> BTW I changed the include directive in C files just to compile it and wou=
ld
> like to update that I included xhci module in grub.elf but there is no si=
gn
> of life on USB keyboard that is connected to USB3.0 on Intel Oxbohill CRB
> (Apollolake SOC).

Just for reference, what is the PCI product and device ID of that
controller? If you get to the grub shell, type "xhci" to view it.

Best regards,
Bj=C3=B8rn Forsman

