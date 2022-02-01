Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEjDW-0004Nw-Iy
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2022 21:48:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34868)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEjDV-0004No-RW
 for grub-devel@gnu.org; Mon, 31 Jan 2022 21:48:25 -0500
Received: from [2607:f8b0:4864:20::830] (port=35607
 helo=mail-qt1-x830.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEjDT-0002Rd-Jk
 for grub-devel@gnu.org; Mon, 31 Jan 2022 21:48:25 -0500
Received: by mail-qt1-x830.google.com with SMTP id j12so13016996qtr.2
 for <grub-devel@gnu.org>; Mon, 31 Jan 2022 18:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=LCxdU6OgmtKFni6Rg/54r+MW+r8pih8Qv1AGkMChRXw=;
 b=GFpH+WYmjnjzWirQlKSXyG6+PrfT6X/ea852wvMwb2bxh6vnJIwTD/Iu3Y4vERwzyG
 G3EOMqCyKoDzXI+xTpo09KM8SASloY/Qs2u2LHpKUUlxvKPU9oPrB+VqkIlNQW/Rh9WZ
 nMMPb7bUq+jWCdeVhizDErbYEzkhjOmdUm4U17aS8SnzB5604DG8bb1Df5SLk4msVetT
 ZlE1oginRWrK+sUjV1vy4iDcn7l0/2dYiuxPnHvWXWX+jv76+/wEvtJXg4cEUVc/gag7
 /SNEMrSoEZ0924zcJXI9m0gYiVbsZZl3MBXGpoWATqmddIhVBzd3Uuvh5kOdBhxz/VEw
 MEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=LCxdU6OgmtKFni6Rg/54r+MW+r8pih8Qv1AGkMChRXw=;
 b=ZTcGRAL0c5iJxWcYi4d3VnivY+HH9u3+qo+6LBkji7iuWjCHCX6D1FpCMvryJ+NvK/
 DPxG1p6MOj4vcUGInNtsXH2cp+ujYaeG3m9xCBjoEnmWx+7QgOpbZjjdt3vZHa39BIKw
 sm99tsFsZtx77OUWeo7apXq98MB7/mc0ZrpHjcZ6kDqfyUbMkiex9fRv0oOyTKhgcQqe
 tSkL8zQxHb3s252JCSUb+FbkTGpC9H6xB4zbsQR9i+1AnuuSag49hTnaIBNv1COn8Nyj
 1ask7dOvnPgZzNOjEoDS4qctPcl8m9Kap+m0Cfg8RUxgJR9RqFbp6JRWd9ZhZ2z87SGk
 6gDQ==
X-Gm-Message-State: AOAM530RZ2rdp1swmNYgj3Yblj/tGteTtPUSGC911WYDCsN+92WWHJdy
 Dg8zSvPdMz9nDbIH/nOWBNhog372ft4j7w==
X-Google-Smtp-Source: ABdhPJzlpar0Mb3w+sMayASTytHyK3sCAUwqPsOSNDPyUhEHhUr3N16MSe+aUETMolMRNPgU16BjkQ==
X-Received: by 2002:ac8:5317:: with SMTP id t23mr17366407qtn.508.1643683702239; 
 Mon, 31 Jan 2022 18:48:22 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id w10sm1708550qtj.73.2022.01.31.18.48.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 31 Jan 2022 18:48:22 -0800 (PST)
Date: Mon, 31 Jan 2022 20:45:47 -0600
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] plainmount: Support decryption of devices encrypted
 in plain mode.
Message-ID: <20220131204547.07e511ac@crass-HP-ZBook-15-G2>
In-Reply-To: <DqBUvBZqJ_7NZFLV0TxBLkS9GL7czP_QvPZasuQCSEFriZQR7-2kzAhkCDlz-vuAXsYRd5-tb5g5gAunUramXqC9aJrwbNT8ulFh6SiIosQ=@fomin.one>
References: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
 <73548fe6-5f26-3883-d069-33806b76bc0d@gmail.com>
 <DqBUvBZqJ_7NZFLV0TxBLkS9GL7czP_QvPZasuQCSEFriZQR7-2kzAhkCDlz-vuAXsYRd5-tb5g5gAunUramXqC9aJrwbNT8ulFh6SiIosQ=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::830
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 01 Feb 2022 02:48:26 -0000

On Mon, 31 Jan 2022 17:40:24 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> 
> On Monday, January 31st, 2022 at 14:15, Milan Broz <gmazyland@gmail.com> wrote:
> 
> > On 30/01/2022 20:40, Maxim Fomin wrote:
> >
> > > This patch introduces support for plain encryption mode (plain dm-crypt) via
> > >
> > > new module and command named 'plainmount'. The command allows to open devices
> > >
> > > encrypted in plain mode (without LUKS) with following syntax:
> > >
> > > +
> >
> > ...
> >
> > > +#define GRUB_PLAINMOUNT_UUID "00000000000000000000000000000000"
> > >
> > > +#define GRUB_PLAINMOUNT_CIPHER "aes-cbc-essiv:sha256"
> > >
> > > +#define GRUB_PLAINMOUNT_DIGEST "ripemd160"
> > >
> > > +#define GRUB_PLAINMOUNT_KEY_SIZE 256
> > >
> > > +#define GRUB_PLAINMOUNT_SECTOR_SIZE 512
> >
> > Sooner or later we will have to change this default in cryptsetup
> >
> > (as ripemd and CBC mode are no longer the best options) and you
> >
> > you will create data corruption here (as there is no way in plain
> >
> > mode to check that the mode is set correctly).
> >
> > Not sure if it is possible, but in normal system it should be required
> >
> > that these parameters are set in /etc/crypttab, grub should perhaps
> >
> > require explicit setting them in config too?
> >
> > Milan
> 
> These default values can be fixed or removed altogether. Some additional points.
> 
> 1. Just to clarify - mounting device in plain mode with wrong parameters (it is irrelevant
> whether default values or explicitly set arguments are wrong) does not case data corruption
> per se, data corruption requires writing to such device. And writing to unformatted device
> is complicated by the fact that no command operating on files will work with such device.
> User can corrupt data only if he uses some grub command which has functionality to write
> arbitrary byte data to arbitrary device (like 'dd' command) at arbitrary device offset.

I agree. I don't think data corruption is a big issue because GRUB
doesn't (generally) write to disks.

> 2. Still, solving this problem may be possible. After decryption additional check can be added -
> test whether some fs is recognized on target device (or some additional virtual device like
> 'lvm' appeared). I will investigate whether this is technically possible and add such checks in
> the next version of the patch.

I thought about this too, but I don't think the lack of a filesystem or
structured data should indicate that the decryption key was bad. It
could be another plainmount or random key data.

> 3. The question of how to keep settings (on live system) is still open because plainmount
> command is not supported by grub-mkconfig yet. I agree that support in grub-mkconfig must
> require explicit parameter setting. These parameters can be specified in /etc/default/grub
> like GRUB_CRYPTODISK_PLAINMOUNT_CIPHER=xxx (and similar for additional parameters). Then
> grub-mkconfig must be changed to recognize such variables.

I think this can be a separate patch series and that grub-mkconfig
should not support plainmount until such a change is made. So it must
be configured by hand. I think this is fine for the niche audience that
will use this.

> Currently plainmount just processes arguments - whether they were generated by mkconfig and
> came from /etc/default/grub (hypothetically) or user directly edited grub.cfg is not in scope.
> 
> What can be done at this step is removing default arguments for cipher/hash/key size
> - this will stimulate user to check arguments correctness. Under current implementation plainmount
> will silently create incorrect disk when these parameters are omiited, so such change will
> impove data safety. Also, from my understanding these cipher/hash types are used rarely nowadays,
> (meaning these default values will likely not be used anyway) so this is additional argument
> to remove them.

I'm fine with default arguments, _if_ the defaults are common (eg. if
cryptsetup has defaults use those). As a user of plainmount, I think
I'd want to always be explicit incase the defaults changed. Of course,
not having defaults is okay too.

Glenn

