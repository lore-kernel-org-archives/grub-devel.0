Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W08Ry-0004rs-Ty
	for mharc-grub-devel@gnu.org; Mon, 06 Jan 2014 06:34:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W08Rp-0004ZM-4e
	for grub-devel@gnu.org; Mon, 06 Jan 2014 06:34:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W08Rh-0005NC-Qo
	for grub-devel@gnu.org; Mon, 06 Jan 2014 06:34:21 -0500
Received: from mail-wg0-f45.google.com ([74.125.82.45]:59957)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W08Rh-0005Mo-LH
	for grub-devel@gnu.org; Mon, 06 Jan 2014 06:34:13 -0500
Received: by mail-wg0-f45.google.com with SMTP id y10so15738797wgg.12
	for <grub-devel@gnu.org>; Mon, 06 Jan 2014 03:34:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=0LAGQ92FdyXoWqADZT+734PjeWw+2Wf7EC53i+EV/Zs=;
	b=kYtpKi142BlR0aMekEnjvgj+hOkzf58NMV3Yk87Hgf+zRAZm/1ghmqyNSQZa1KTgfv
	qZWmKJwJprmQ23JLx0FOqTA+05PK6CEyYhI99vB8GsR+vtmwAmEWyz4190NXIf4XzxO3
	rspc6x1AQXnKlDkZ8Kuu5NLJSobp61l90A+iOfJ8Z+e3D6SwKp19VxPZw5N7ibzwTZSl
	aQniOCWerIDO3kmCYg6VeDFZ9pjyPmflqsX93gwdg1v8jJJCwMrXuEh3I/oDCWnA7Tb1
	QUkLQeeLWx2HIOh6+G06NlBADoBESUQrNXAWxMI54QQsCqiUAxzeQJEVRSnYQd1Mn/iD
	oGJA==
X-Gm-Message-State: ALoCoQlKsrFC1mW5nK4KKF7wFLqvcOBV+pPHqMau2AJUtQUsklPjTfmod2CEiPR9Ul/ROhVJMBGO
X-Received: by 10.180.21.166 with SMTP id w6mr1673187wie.31.1389008052293;
	Mon, 06 Jan 2014 03:34:12 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net. [46.235.226.95])
	by mx.google.com with ESMTPSA id gd5sm17468309wic.0.2014.01.06.03.34.10
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 06 Jan 2014 03:34:11 -0800 (PST)
Date: Mon, 6 Jan 2014 11:34:25 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix name of default boot image on AArch64
Message-ID: <20140106113425.GG29433@bivouac.eciton.net>
References: <1388566476-1312-1-git-send-email-arvidjaar@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1388566476-1312-1-git-send-email-arvidjaar@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.45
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
X-List-Received-Date: Mon, 06 Jan 2014 11:34:29 -0000

On Wed, Jan 01, 2014 at 12:54:36PM +0400, Andrey Borzenkov wrote:
> According to UEFI 2.4 specification, default boot file name on AArch64
> is BOOTAA64.EFI (3.4.1.1 Removable Media Boot Behavior).
> 
> ---
>  util/grub-install.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 8cfe0ea..d3b9db7 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1091,7 +1091,7 @@ main (int argc, char *argv[])
>  	      efi_file = "BOOTARM.EFI";
>  	      break;
>  	    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> -	      efi_file = "BOOTAARCH64.EFI";
> +	      efi_file = "BOOTAA64.EFI";
>  	      break;
>  	    default:
>  	      grub_util_error ("%s", _("You've found a bug"));
> -- 
> tg: (668add2..) u/aarch64-default-boot (depends on: master)

Oops - muscle memory override.
My only excuse is that current Tianocore Bds for arm* is not conformant
to the removable media boot behaviour, so this could not currently be
tested. Fixing this is on my to-do list for Q1.
Could this be applied please?

/
    Leif

