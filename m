Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xx9Lc-0005uI-6X
	for mharc-grub-devel@gnu.org; Sat, 06 Dec 2014 02:00:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xx9LV-0005r2-2N
	for grub-devel@gnu.org; Sat, 06 Dec 2014 02:00:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xx9LP-00051Z-R7
	for grub-devel@gnu.org; Sat, 06 Dec 2014 02:00:01 -0500
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:46404)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xx9LP-000511-EZ
	for grub-devel@gnu.org; Sat, 06 Dec 2014 01:59:55 -0500
Received: by mail-lb0-f175.google.com with SMTP id u10so1571106lbd.20
	for <grub-devel@gnu.org>; Fri, 05 Dec 2014 22:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=/WV4xRPdlEXXh9Nb0oTChMfLExwfcB5K9dq5uyI+yiI=;
	b=YX6Z4KR5lCPzb5PPO3mjIvbcJHhOHFCUGk0d+pUAyO9wzKEjbWbUdaDqkHfVFIQ/90
	ge4megheicC9DpzXHpyBpox7ESIYdvrRUEAR0p9Sl9l9SGeksCzaDRsB8ci6ZJwrJ6aZ
	jKSThadKYj7IZsBweugi1i7w3Zbpfx1h3K7JyI+L5Z1OsqjTA2xXMYoMVnXl/DqxSehB
	IarmHMzKWmJDrHfKbQJ1Z5Rs4WeWUaX7SGrk+I8E5LN6t5Yx/b3z9FWZrkP1btZLFemA
	rZpZbdJvI1D0vgyuSETdY7h9seY7620VAfeBRsq1hoCBJeVdJHKJzE4Um1s+62V0pLbZ
	stHQ==
X-Received: by 10.152.121.65 with SMTP id li1mr6310799lab.17.1417849193616;
	Fri, 05 Dec 2014 22:59:53 -0800 (PST)
Received: from opensuse.site (ppp91-76-15-25.pppoe.mtu-net.ru. [91.76.15.25])
	by mx.google.com with ESMTPSA id
	g2sm8958972lbd.35.2014.12.05.22.59.52 for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 05 Dec 2014 22:59:52 -0800 (PST)
Date: Sat, 6 Dec 2014 09:59:51 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH] bash-completion: Remove obsolete usage of 'have' function
Message-ID: <20141206095951.269bdf8c@opensuse.site>
In-Reply-To: <1417836143-14836-1-git-send-email-floppym@gentoo.org>
References: <1417836143-14836-1-git-send-email-floppym@gentoo.org>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sat, 06 Dec 2014 07:00:06 -0000

=D0=92 Fri,  5 Dec 2014 22:22:23 -0500
Mike Gilbert <floppym@gentoo.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Recent versions of bash-completion do not provide the 'have' function.

It still does as of today GIT.

> To keep things simple, this patch just removes it completely.

No, that is not what was intended when 'have' was deprecated. You should
put completion for each command in separate function which is then
autoloaded on demand.

> ---
>  ChangeLog                                      |  4 ++
>  util/bash-completion.d/grub-completion.bash.in | 66 +++++---------------=
------
>  2 files changed, 17 insertions(+), 53 deletions(-)
>=20
> diff --git a/ChangeLog b/ChangeLog
> index a9ed5aa..3554467 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,3 +1,7 @@
> +2014-12-05  Mike Gilbert  <floppym@gentoo.org>
> +	* util/bash-completion.d/grub-completion.bash.in: Remove references to
> +	'have' function.
> +
>  2014-12-05  Andrei Borzenkov  <arvidjaar@gmail.com>
> =20
>  	* tests/util/grub-shell.in: Support --files also for netboot.
> diff --git a/util/bash-completion.d/grub-completion.bash.in b/util/bash-c=
ompletion.d/grub-completion.bash.in
> index 44bf135..2b98004 100644
> --- a/util/bash-completion.d/grub-completion.bash.in
> +++ b/util/bash-completion.d/grub-completion.bash.in
> @@ -165,15 +165,8 @@ _grub_set_entry () {
>      fi
>  }
> =20
> -__grub_set_default_program=3D"@grub_set_default@"
> -have ${__grub_set_default_program} && \
> -    complete -F _grub_set_entry -o filenames ${__grub_set_default_progra=
m}
> -unset __grub_set_default_program
> -
> -__grub_reboot_program=3D"@grub_reboot@"
> -have ${__grub_reboot_program} && \
> - complete -F _grub_set_entry -o filenames ${__grub_reboot_program}
> -unset __grub_reboot_program
> +complete -F _grub_set_entry -o filenames @grub_set_default@
> +complete -F _grub_set_entry -o filenames @grub_reboot@
> =20
> =20
>  #
> @@ -197,10 +190,7 @@ _grub_editenv () {
>                  create list set unset"
>  }
> =20
> -__grub_editenv_program=3D"@grub_editenv@"
> -have ${__grub_editenv_program} && \
> - complete -F _grub_editenv -o filenames ${__grub_editenv_program}
> -unset __grub_editenv_program
> +complete -F _grub_editenv -o filenames @grub_editenv@
> =20
> =20
>  #
> @@ -218,10 +208,7 @@ _grub_mkconfig () {
>          _filedir
>      fi
>  }
> -__grub_mkconfig_program=3D"@grub_mkconfig@"
> -have ${__grub_mkconfig_program} && \
> - complete -F _grub_mkconfig -o filenames ${__grub_mkconfig_program}
> -unset __grub_mkconfig_program
> +complete -F _grub_mkconfig -o filenames @grub_mkconfig@
> =20
> =20
>  #
> @@ -253,15 +240,8 @@ _grub_setup () {
>      fi
>  }
> =20
> -__grub_bios_setup_program=3D"@grub_bios_setup@"
> -have ${__grub_bios_setup_program} && \
> - complete -F _grub_setup -o filenames ${__grub_bios_setup_program}
> -unset __grub_bios_setup_program
> -
> -__grub_sparc64_setup_program=3D"@grub_sparc64_setup@"
> -have ${__grub_sparc64_setup_program} && \
> - complete -F _grub_setup -o filenames ${__grub_sparc64_setup_program}
> -unset __grub_sparc64_setup_program
> +complete -F _grub_setup -o filenames @grub_bios_setup@
> +complete -F _grub_setup -o filenames @grub_sparc64_setup@
> =20
> =20
>  #
> @@ -304,10 +284,7 @@ _grub_install () {
>          _filedir
>      fi
>  }
> -__grub_install_program=3D"@grub_install@"
> -have ${__grub_install_program} && \
> - complete -F _grub_install -o filenames ${__grub_install_program}
> -unset __grub_install_program
> +complete -F _grub_install -o filenames @grub_install@
> =20
> =20
>  #
> @@ -326,10 +303,7 @@ _grub_mkfont () {
>          _filedir
>      fi
>  }
> -__grub_mkfont_program=3D"@grub_mkfont@"
> -have ${__grub_mkfont_program} && \
> - complete -F _grub_mkfont -o filenames ${__grub_mkfont_program}
> -unset __grub_mkfont_program
> +complete -F _grub_mkfont -o filenames @grub_mkfont@
> =20
> =20
>  #
> @@ -357,10 +331,7 @@ _grub_mkrescue () {
>          _filedir
>      fi
>  }
> -__grub_mkrescue_program=3D"@grub_mkrescue@"
> -have ${__grub_mkrescue_program} && \
> - complete -F _grub_mkrescue -o filenames ${__grub_mkrescue_program}
> -unset __grub_mkrescue_program
> +complete -F _grub_mkrescue -o filenames @grub_mkrescue@
> =20
> =20
>  #
> @@ -399,10 +370,7 @@ _grub_mkimage () {
>          _filedir
>      fi
>  }
> -__grub_mkimage_program=3D"@grub_mkimage@"
> -have ${__grub_mkimage_program} && \
> - complete -F _grub_mkimage -o filenames ${__grub_mkimage_program}
> -unset __grub_mkimage_program
> +complete -F _grub_mkimage -o filenames @grub_mkimage@
> =20
> =20
>  #
> @@ -421,10 +389,7 @@ _grub_mkpasswd_pbkdf2 () {
>          _filedir
>      fi
>  }
> -__grub_mkpasswd_pbkdf2_program=3D"@grub_mkpasswd_pbkdf2@"
> -have ${__grub_mkpasswd_pbkdf2_program} && \
> - complete -F _grub_mkpasswd_pbkdf2 -o filenames ${__grub_mkpasswd_pbkdf2=
_program}
> -unset __grub_mkpasswd_pbkdf2_program
> +complete -F _grub_mkpasswd_pbkdf2 -o filenames @grub_mkpasswd_pbkdf2@
> =20
> =20
>  #
> @@ -459,10 +424,7 @@ _grub_probe () {
>          _filedir
>      fi
>  }
> -__grub_probe_program=3D"@grub_probe@"
> -have ${__grub_probe_program} && \
> - complete -F _grub_probe -o filenames ${__grub_probe_program}
> -unset __grub_probe_program
> +complete -F _grub_probe -o filenames @grub_probe@
> =20
> =20
>  #
> @@ -481,9 +443,7 @@ _grub_script_check () {
>          _filedir
>      fi
>  }
> -__grub_script_check_program=3D"@grub_script_check@"
> -have ${__grub_script_check_program} && \
> - complete -F _grub_script_check -o filenames ${__grub_script_check_progr=
am}
> +complete -F _grub_script_check -o filenames @grub_script_check@
> =20
> =20
>  # Local variables:


