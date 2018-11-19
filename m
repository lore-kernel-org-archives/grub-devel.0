Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOnmx-000211-HE
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2018 12:56:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52202)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gOnmt-0001yv-IB
	for grub-devel@gnu.org; Mon, 19 Nov 2018 12:56:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gOnmr-0005l2-Lv
	for grub-devel@gnu.org; Mon, 19 Nov 2018 12:56:42 -0500
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:44016)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gOnmp-0005Yg-PB
	for grub-devel@gnu.org; Mon, 19 Nov 2018 12:56:40 -0500
Received: by mail-wr1-x441.google.com with SMTP id r10so15505595wrs.10
	for <grub-devel@gnu.org>; Mon, 19 Nov 2018 09:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=2+7ULJ8UdRhKBjH6V+0/5Dg2H1MCxC4N7vW/NTscPj4=;
	b=gCGRpUv3QMowRDmiexrik1llKUsBrI22R0Nmkc9ngyPM1dqSR3OFcRqFtEoAaiCsFX
	ivW18MHBe5xt819gj6J05z7+TcC6ALsmqSLevP0/9AY6j9jsNxmTjnG3yMwgRZPSEcG4
	ZZVVa9qIfIFamheM4HjLGJpKxfc9AkrTyK6I8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=2+7ULJ8UdRhKBjH6V+0/5Dg2H1MCxC4N7vW/NTscPj4=;
	b=NcTEIwHl/ylsMJIyrULyP/I4Ok4DZPnBjVljM9R7FWnA5AsL/5MvTAdNS4/Vr90qSi
	CqIFaT+kyENU6BAlcDTUZ6IBe+7D49vnGHykjZi1EUWQ/IuGPawqPo4r7z5l9DszNkOl
	9dyz37FT+F10mC8EJuK8UoZZ+AU2JEdpFUxQDDqcfbbWCBh099gv8rE55Mgr5FAKgaKy
	H44J3SlSFyrvfRlMvmBMCNL68fWPil4dUy2VBIm66GXp8SHEmWUPR782nQ4X7eIP361x
	YvosgyQs553OBQ9r/TOpDvhGls2+GR+tu/wEVvGGKhpCOVSsHDO4Y2OswV0hcKftPhCu
	TyxA==
X-Gm-Message-State: AA+aEWYGmzc+8MqHJz5G83X8/Jz8JgtNHiQfbPUEPcVLW8lz5GN7yvMj
	hD65tlX1NBcC1Qag0rq2uOAXeg==
X-Google-Smtp-Source: AFSGD/XGyt40lo6haP3rYDqTirRIZ+8QQr/xe3L/YUHjzOIU7JxhhcaQjTDcGbAN45XSyFjnKZbh2Q==
X-Received: by 2002:adf:8421:: with SMTP id 30mr1752491wrf.153.1542650198714; 
	Mon, 19 Nov 2018 09:56:38 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	y185sm6726707wmg.34.2018.11.19.09.56.37
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 19 Nov 2018 09:56:37 -0800 (PST)
Date: Mon, 19 Nov 2018 17:56:36 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andreas Schwab <schwab@suse.de>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	Peter Jones <pjones@redhat.com>, Paul Walmsley <paul.walmsley@sifive.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v3 10/10] fdt: Add device tree file type
Message-ID: <20181119175636.obhbutrc7idndcln@bivouac.eciton.net>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-11-agraf@suse.de> <mvm8t1pe5s2.fsf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvm8t1pe5s2.fsf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Mon, 19 Nov 2018 17:56:44 -0000

On Mon, Nov 19, 2018 at 11:11:09AM +0100, Andreas Schwab wrote:
> On Nov 14 2018, Alexander Graf <agraf@suse.de> wrote:
> 
> > diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> > index a4c6e8036..d8ebe648e 100644
> > --- a/grub-core/loader/efi/fdt.c
> > +++ b/grub-core/loader/efi/fdt.c
> > @@ -123,7 +123,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ ((unused)),
> >        return GRUB_ERR_NONE;
> >      }
> >  
> > -  dtb = grub_file_open (argv[0]);
> > +  dtb = grub_file_open (argv[0], GRUB_FILE_TYPE_DEVICE_TREE);
> >    if (!dtb)
> >      goto out;
> >  
> 
> Looks like this has been obsoleted by commit dfb1742aab?

Actually, that one does not do anything sensible in
grub-core/commands/efi/shim_lock.c
so that hunk would be worth considering including.

Treating DT and ACPI equally sounds sensible to me.

/
    Leif

