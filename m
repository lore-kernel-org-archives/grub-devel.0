Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag85B-0001M9-5k
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 05:49:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42103)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag852-0001AA-Jj
	for grub-devel@gnu.org; Wed, 16 Mar 2016 05:49:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag851-0006fI-Fj
	for grub-devel@gnu.org; Wed, 16 Mar 2016 05:49:28 -0400
Received: from mail-ig0-x233.google.com ([2607:f8b0:4001:c05::233]:36686)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag851-0006fE-An
	for grub-devel@gnu.org; Wed, 16 Mar 2016 05:49:27 -0400
Received: by mail-ig0-x233.google.com with SMTP id nk17so89580489igb.1
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 02:49:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=svXTBF4pbjCRzffLhhn7mEJ/oCrWaCaPIsNv4IuyMJw=;
	b=mZ+s4I+QrBnG0ysltipPwK9VoKFC9Z8d9iN4CKMAI5+GVet+xlWgx/ZrpTeKn0kz9R
	Ou8LY62L05/YBTz5zy4g1AALX/ZWEfVzXZA1qk9iK1DU8hbojgKkpYwn1DCxhsiWZDqm
	pG1C/IDGmIGyUd3srTuLGPccs6EAm/tuj1JidhlfT4ZCI1Wxw2Fd0lXe0zNT8s74wznv
	+3RAUgI9/PBdtuI9dQ++NJUJIuH1setTiP5PJJBrjqtyuf8xx60suOC/dIfOFFtVAEK4
	pYa0Vo0U/Si19ubbc34+YcjoA9Arv+cfM+XySrM2aNAv2rsJ+z6RKUbx3+FPkvWV9rdH
	hSkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=svXTBF4pbjCRzffLhhn7mEJ/oCrWaCaPIsNv4IuyMJw=;
	b=hXBTETSanur4QSyVo46rtcSg4Yz80tSjQUlnmHnsOBTeY5tDwbkYdgzq6cwbTQ5KsZ
	TE19jaxSpPpQQ8Sd98qii/jB7lmI1E8KdN3Kl2ka699ggKQwpBGRGP3Hg40dQWjieUzc
	w83mezTWFaYuzBPrurNwcIA6REiunVNGfiBao8AqCDTsyzkO3oLT3NUtKDNwimIIdKzc
	+Hyru0oxq8DM/q4h4b07L/cCngkT/n194lHagcavjRSb8rjKjNMQVsM553w6CcfpZ0rP
	U6O+FwoOCoiHLTlcT1p7SomkauXnK9nlwAtvWpFVDE6LkQ7oeRCwr3fmZ3K01kdM+Vnk
	Hf3g==
X-Gm-Message-State: AD7BkJINvnKxr3u8rUcSgR1rPFek8V85wUVfrjzorZXIQeYv3u1zIo0gz0ZeRWQMkfY6s9pIRcGin8kVd+QU6w==
MIME-Version: 1.0
X-Received: by 10.50.65.68 with SMTP id v4mr3930134igs.82.1458121766656; Wed,
	16 Mar 2016 02:49:26 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 16 Mar 2016 02:49:26 -0700 (PDT)
In-Reply-To: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
Date: Wed, 16 Mar 2016 12:49:26 +0300
Message-ID: <CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::233
Cc: mpe@ellerman.id.au, nikunj@linux.vnet.ibm.com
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
X-List-Received-Date: Wed, 16 Mar 2016 09:49:35 -0000

On Wed, Mar 16, 2016 at 11:35 AM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
> While testing netboot on ppc64, found that the grub_net_default_server
> is not set even when the dhcp response has sent the server IP. This would
> result in a failure during netbooting with following error:
>
> error: no server is specified.
>
> This patch sets the is_def variable which would result in setting the
> grub_net_default_server and then netboot from the server.
>
> Signed-off-by: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
> ---
>  grub-core/net/bootp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index a088244..74b8b79 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -278,7 +278,7 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
>      }
>    grub_net_configure_by_dhcp_ack (name, card,
>                                   0, (const struct grub_net_bootp_packet *) nb->data,
> -                                 (nb->tail - nb->data), 0, 0, 0);
> +                                 (nb->tail - nb->data), 1, 0, 0);

That's wrong, sorry. "is default" is intended to be used from initial
configuration based on information from firmware (i.e. - firmware does
PXE boot and we configure interface based on PXE packet firmware made
available for us). If you call net_bootp manually, server is stored in
environment variable net_<if>_dhcp_server_name; you are free to use it
as needed, e.g. set $root and $prefix.

Does your platform use PXE or some other protocol for netboot? We may
need to provide platform-specific network configuration function that
understands how to fetch information from firmware.

>    grub_free (name);
>    if (grub_errno)
>      grub_print_error ();
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

