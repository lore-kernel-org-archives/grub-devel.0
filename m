Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aK1Wi-0000c1-0Q
	for mharc-grub-devel@gnu.org; Fri, 15 Jan 2016 05:22:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38983)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aK1Wf-0000bi-Sn
	for grub-devel@gnu.org; Fri, 15 Jan 2016 05:22:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aK1We-0003yL-QX
	for grub-devel@gnu.org; Fri, 15 Jan 2016 05:22:37 -0500
Received: from mail-io0-x22d.google.com ([2607:f8b0:4001:c06::22d]:33348)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aK1We-0003y5-MF
	for grub-devel@gnu.org; Fri, 15 Jan 2016 05:22:36 -0500
Received: by mail-io0-x22d.google.com with SMTP id q21so482146909iod.0
	for <grub-devel@gnu.org>; Fri, 15 Jan 2016 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=fScAwSBP5toBdzf301OxK3bGKrUOpH8u7zE2xsCbUow=;
	b=lUPxPtfGwiXsyMcN50Pgj39zzS8DMk4XhoIbkcT+nKG6Jl+KuPgq1gpKUp0OFsoRwC
	2Osbur2Wu2PqCK+aZW3+CimaB5y5dlaiJyRw4nXWa37qZdHQc3KSx/1S/MWtdTCpYVNI
	0WJakpI9tNKPrt1kgMQJdfJ2cBYEJFuZmfq2eXKrjarOA2ATENNIpzDKOm81d5NRx1x7
	i0/W7IkIH2QbfKxL5tj0WDpg/B/VZ0bO+WtHOEFyX7TWgCQ2uJUD0qdWX2ZOnJMG+boN
	yBzvXMRckbF7QW5IzJAsiFUeNca2vWt/+X5+Nwxun0nzDKJMUDttuH/yNz8O9USoYN0P
	tyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=fScAwSBP5toBdzf301OxK3bGKrUOpH8u7zE2xsCbUow=;
	b=lWgGBno8GzUs1YFpvvDcxUe8HrGZnkXrVPZpxW+9A5jaaZq1XrOXnzXKDeAic6Sxe+
	OfwlvFjKydRJTuN54nbZaF6P/ft5DcSdgapFXk+NzsGBRqgUtvUERrnw56Z8oQRhy/hd
	kruNJP1rPSPeRhAttoSVMqzLbl5+NJ/67QiuzrsXauEKYKuBrUj9mKM3eHwcXLUiRshE
	74bpLNPYPkp7m6K+sWo+mCi1etWS02/ur8PX2C4nWqOnZod2YEmhnLydRbOT5SsJG9/X
	GXqWORWWNiI0uA9fpeBlAwGnvn2e4D4Pg+VnvDh+6aM6DfAVAum4+03nzMDA0qzKS3wd
	EKNw==
X-Gm-Message-State: ALoCoQluQNAsgXmKn7+5BEDNKL0DBshKvjmwIu7KNCcRbR2E8LhvW2NfyClTbxKPC5ztaO/5YOd+7+lBI44Igh7upfaoih/Gag==
MIME-Version: 1.0
X-Received: by 10.107.138.164 with SMTP id c36mr11259180ioj.82.1452853355744; 
	Fri, 15 Jan 2016 02:22:35 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Fri, 15 Jan 2016 02:22:35 -0800 (PST)
In-Reply-To: <5698C704.6050102@gmx.fr>
References: <5698C704.6050102@gmx.fr>
Date: Fri, 15 Jan 2016 13:22:35 +0300
Message-ID: <CAA91j0Vd9yHYj1uv7uoe9ws63tCOF9w7KOyZ38LSVZFQy_bLbw@mail.gmail.com>
Subject: Re: Setting config_directory to prefix at grub launch time
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22d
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
X-List-Received-Date: Fri, 15 Jan 2016 10:22:38 -0000

On Fri, Jan 15, 2016 at 1:16 PM, Arbiel (gmx) <arbiel.perlacremaz@gmx.fr> wrote:
> In the Ubuntu distributions, there is a /etc/grub.d/41_custom which
> creates the following lines in the grub configuration file
>
> ### BEGIN /etc/grub.d/41_custom ###
> if [ -f  ${config_directory}/custom.cfg ]; then
>   source ${config_directory}/custom.cfg
> elif [ -z "${config_directory}" -a -f  $prefix/custom.cfg ]; then
>   source $prefix/custom.cfg;
> fi
> ### END /etc/grub.d/41_custom ###
>
> In the custom.cfg file, I use the source command to insert some private
> scripts stored in a ${prefix}/greffons/ directory. However, when the
> configuration file has been the target of a configfile command, the
> source of my private scripts becomes ${config_file}/greffons/. To be
> compatible to all situations, I need to have config_file set to prefix
> at the beginning of grub's running, as at this very moment prefix also
> is the directory of the configuration file.
>

config_directory is managed by grub to point to current source of
configuration. If you always need to use prefix, just always use
prefix. I'm afraid I do not understand the problem.

