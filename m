Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVaoa-00062A-3c
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2016 03:16:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53295)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVaoX-00061P-ND
	for grub-devel@gnu.org; Tue, 16 Feb 2016 03:16:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVaoW-0007aJ-M8
	for grub-devel@gnu.org; Tue, 16 Feb 2016 03:16:53 -0500
Received: from mail-ig0-x230.google.com ([2607:f8b0:4001:c05::230]:34810)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVaoW-0007aB-IN
	for grub-devel@gnu.org; Tue, 16 Feb 2016 03:16:52 -0500
Received: by mail-ig0-x230.google.com with SMTP id g6so25819456igt.1
	for <grub-devel@gnu.org>; Tue, 16 Feb 2016 00:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=qbttxdVeRQm6dts7UkFvAUTmM4nTqrf8ILFi97aBME0=;
	b=YdhVp3UTgDEY+5J3ND/JxQ3giWdyzv4KrhUgNag7WcSjFb/NYNLx2DlTFWHomleQqI
	S2A/G60DCiu8QZSN84RiUNVMLQhevELuv2rwNqlTC+QL53TeUGr03lw/VKnAJyXALQNN
	owR5ycHTBWMYdgTikj+hApzp7+8wyykL7nBcwqG8ppYZtjbuBcvSSCEeWQ96DQcc7pDh
	obNx5VAvnjLCEiy+TLdMaiLh35yfeYvWCSpg809o52wlD3AyY+FGi4n+Vmk08KuVGxo7
	tXuTfSn6otKuwwue6uhaFDJaLzWm1C5jZyjMGtlN+cHB2YXrHbwBfRe8MUJEdqU6v3+3
	yEOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=qbttxdVeRQm6dts7UkFvAUTmM4nTqrf8ILFi97aBME0=;
	b=Wbzc4iinmn/csmy4ryjA+eAvgO4vHcd969lXUdbRXFCEV3CiGAoBygYdfZd0ILKI4O
	aw2HCIIzkvKO2a1revFezSdiQI3X1LW2eU8yAMmFvD37OFn5PxINcN42ggx5IzgU9si5
	Jb7Sx8mP1d5YWAmG7wZ3jJadKqmZjEBelHqjtksRqC9BXx8ttylreZV7HD9SKbfxK5jl
	Xu1Hu7vfnWdi4K1/D/vdY95nDNrpwqqHBG23UZwZL9xs4+qEo7zIgdrecQ53zZYmFP/R
	9Bn/Ze8EsVBKRAWqN8Vb04bgbmvly39QivqxRRQ6/3NLG4yTaFcCvLx+Tb3Vn0fGGOqN
	tvcQ==
X-Gm-Message-State: AG10YOTWAIMRrilDGlKcQYgFfxrhT3Nue1M9v/b+Zq6LNwLs5zo7jSaar6pNU8pEAVhAQ4WBUSubwc+DvILZdw==
MIME-Version: 1.0
X-Received: by 10.50.55.38 with SMTP id o6mr7174093igp.82.1455610611834; Tue,
	16 Feb 2016 00:16:51 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Tue, 16 Feb 2016 00:16:51 -0800 (PST)
In-Reply-To: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
References: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
Date: Tue, 16 Feb 2016 11:16:51 +0300
Message-ID: <CAA91j0X3aN0=12Zyx_NTCbFGKLbJPwo54Bg4sQeSTh8XieDz-g@mail.gmail.com>
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::230
Cc: Eric Snowberg <eric.snowberg@oracle.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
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
X-List-Received-Date: Tue, 16 Feb 2016 08:16:54 -0000

On Mon, Feb 15, 2016 at 10:11 PM, Eric Snowberg
<eric.snowberg@oracle.com> wrote:
> Fix the open firmware path property for sun4v SPARC systems. These
> platforms do not have a /sas/ within their path.  Over time
> different OF addressing schemes have been supported. There
> is no generic addressing scheme that works across every HBA.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/osdep/linux/ofpath.c |  192 +++++++++++++++++++++++++++++++++++++++-
>  1 files changed, 190 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.c
> index a79682a..de51c57 100644
> --- a/grub-core/osdep/linux/ofpath.c
> +++ b/grub-core/osdep/linux/ofpath.c
...
> @@ -444,6 +525,111 @@ of_path_of_scsi(const char *sys_devname __attribute__((unused)), const char *dev
>      }
>    else
>      {
> +#ifdef __sparc__
> +      int vendor = 0, device_id = 0;
> +      check_hba_identifiers(sysfs_path, &vendor, &device_id);
> +
> +      if (vendor == 0x1000) /* LSI Logic Vendor ID */
> +        {
> +           /* Over time different OF addressing schemes have been supported */
> +           /* There is no generic addressing scheme that works across */
> +           /* every HBA */
> +          switch (device_id)
> +            {
> +            case 0x30: /* Rhea, Jasper 320, LSI53C1020/1030 */
> +            case 0x50: /* SAS-1068E                         */
> +            case 0x56: /* SAS-1064E                         */
> +            case 0x58: /* Pandora SAS-1068E                 */
> +            case 0x5d: /* Aspen, Invader, LSI SAS-3108      */
> +            case 0x79: /* Niwot, SAS 2108                   */

That really does not scale. Can we enumerate device aliases and take
diskN and cdromN? So that we do not need to duplicate OBP logic?

