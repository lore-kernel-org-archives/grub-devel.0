Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XWK3M-0000Z3-9A
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2014 02:58:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XWK3F-0000Xx-Eh
	for grub-devel@gnu.org; Tue, 23 Sep 2014 02:58:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XWK3A-0003rc-DY
	for grub-devel@gnu.org; Tue, 23 Sep 2014 02:58:17 -0400
Received: from mail-wg0-x22f.google.com ([2a00:1450:400c:c00::22f]:57858)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XWK3A-0003qs-62
	for grub-devel@gnu.org; Tue, 23 Sep 2014 02:58:12 -0400
Received: by mail-wg0-f47.google.com with SMTP id y10so4085567wgg.18
	for <grub-devel@gnu.org>; Mon, 22 Sep 2014 23:58:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=WQh2h7LSkfyxtF3tk/xgikBlxu1NvTEX6xn9E/U2uzY=;
	b=kCUpuco3BLZAx7JbZct3ipZIuCzvn61ddoCKYq5IIsvphspTWeaq9QyCXtG/mrKl1K
	svo/Vurl4NGh3VuVnnvJUCxJKu8IHMAOIzQJvSWwLgzcpMOSPfdLwMajucP7DPQhdLOf
	EQGiBzrvypzSXkkqRxF9HGLnnlUAREwMHWVwaznAW2LcOS3HkHdt8Qn2hzHxqaIcXjj8
	jwOQyAONo1OFSeuOA7hRQA3jzJnrIBTfaG8nwIlJo2aJ0KkOAZWMdtf51F4kX+Ps3a8g
	yWrfDx/8OR78cKi5FW4aAwKmlxWrXzHBr1ZlPL98bl0W8YVSdfIDAZEXJldPVVBihFNA
	G7ww==
X-Received: by 10.180.107.100 with SMTP id hb4mr848609wib.59.1411455485902;
	Mon, 22 Sep 2014 23:58:05 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id hh7sm4534125wjb.34.2014.09.22.23.58.02
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 22 Sep 2014 23:58:04 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 23 Sep 2014 14:52:03 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix booting xenlinux kerenl error not on a xen domain
Message-ID: <20140923065202.GA23913@linux-dsax.tai.apac.novell.com>
References: <1411030716-31503-1-git-send-email-mchang@suse.com>
	<541EEE46.2090500@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <541EEE46.2090500@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22f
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
X-List-Received-Date: Tue, 23 Sep 2014 06:58:22 -0000

On Sun, Sep 21, 2014 at 05:27:02PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 18.09.2014 10:58, Michael Chang wrote:
> > There are two types of xen enabled kernel in linux, one is called
> > xenlinux which is older and can only boot on xen domain but not on any
> > real hardware without xen hypervisor. The other is called pvops which
> > can boot on xen domain as well as real hardware.
> > 
> > This patch is to prevent booting xenlinux kernel on real hardware by
> > filtering it out from boot menu. If not the error will show up when
> > attempting to boot it.
> > 
> > "Loading Linux xen ..."
> > error: invalid magic number
> > Loading initial ramdisk
> > error: you need to load the kernel first"
> > 
> > This patch achieves it by checking the host type, then disable xenlinux
> > kernel from booting on hosts that is not xen pv domU, and meanwhile
> > allow xen pvops kernel to boot.
> > ---
> >  util/grub.d/10_linux.in |   24 ++++++++++++++++++++++++
> >  1 files changed, 24 insertions(+), 0 deletions(-)
> > 
> > diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> > index d2e2a8f..b055ccc 100644
> > --- a/util/grub.d/10_linux.in
> > +++ b/util/grub.d/10_linux.in
> > @@ -207,6 +207,30 @@ while [ "x$list" != "x" ] ; do
> >      fi
> >    done
> >  
> > +  # check if host is xen pv domU
> > +  if [ ! -e /proc/xen/xsd_port -a -e /proc/xen ]; then
> > +    dmi=/sys/class/dmi/id
> > +    if [ -r "${dmi}/product_name" -a -r "${dmi}/sys_vendor" ]; then
> > +      product_name=`cat ${dmi}/product_name`
> > +      sys_vendor=`cat ${dmi}/sys_vendor`
> > +      if test "${sys_vendor}" = "Xen" -a "${product_name}" = "HVM domU"; then
> > +	# host is xen HVM guest
> > +	xen_pv_domU=false
> > +      fi
> > +    fi
> > +  else
> > +    xen_pv_domU=false
> > +  fi
> > +
> Please don't determine system type at config file generation. Think of
> e.g. systems that can be bootable in either configuration. Use $grub_cpu
> and $grub_platofem runtime variables.

The question is the config could be loaded by pygrub. It's unclear to me
in this case whether $grub_platform runtime variable will be set or not. 

> > +  if test "$xen_pv_domU" = "false" ; then
> > +    # prevent xen kernel without pv_opt support from booting
> > +    if (grep -qx "CONFIG_XEN=y" "${config}" 2> /dev/null && ! grep -qx "CONFIG_PARAVIRT=y" "${config}" 2> /dev/null); then
> We're moving away from grepping in $config. Can you see if it can be
> integrated with grub_file?

Thanks for pointing me this, I'll try integrating the check into
grub-file utility.

regards,
Michael

> > +      echo "Skip xenlinux kernel $linux" >&2
> > +      list=`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
> > +      continue
> > +    fi
> > +  fi
> > +
> >    initramfs=
> >    if test -n "${config}" ; then
> >        initramfs=`grep CONFIG_INITRAMFS_SOURCE= "${config}" | cut -f2 -d= | tr -d \"`
> > -- 1.7.3.4 _______________________________________________ Grub-devel
> > mailing list Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> > 
> 
> 

