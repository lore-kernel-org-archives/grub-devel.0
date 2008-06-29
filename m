Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD2Or-0005nf-1q
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 15:17:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD2Op-0005nS-64
	for grub-devel@gnu.org; Sun, 29 Jun 2008 15:17:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD2Om-0005mw-J3
	for grub-devel@gnu.org; Sun, 29 Jun 2008 15:17:21 -0400
Received: from [199.232.76.173] (port=41517 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD2Om-0005mt-Ct
	for grub-devel@gnu.org; Sun, 29 Jun 2008 15:17:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:44250)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KD2Ol-0000X6-W3
	for grub-devel@gnu.org; Sun, 29 Jun 2008 15:17:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so580320tia.10
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 12:17:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=QqjVy4dFYKBWh4pM7klhVEOWbQwE+GHkoOfHzV5VfL4=;
	b=pANAGvKyqjNHNUwxj635yV4Lld3neEzC0t82ZTqj8e8BkMCAW11KrwX/zcmMafU9Im
	KWfVdszQMINSF3e4JNlhOByYD8/qYQZD7gvIkijK2e5Xd9/xfKXxcNAKoP/Ti20hv7Z0
	qt06dUc9xQPsP2+H25KmFzLnjwNN5y3J9SXaY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=vuQ4Zbey5kwHr0aLdpWEgxgqOB313tmHhovvK3/voHKUs/CBaquM9/4i0zS8N8RkvY
	WxcMctt1ZOMAM0g+XvgVwS+VGcBsfYVi2litJiaATXimIWl0Gx123HIpuqUO2WXASX7/
	Ev8MffMD4Z1bUaqXdBMpJti/rQbWWyjcxeT+E=
Received: by 10.110.84.2 with SMTP id h2mr3832274tib.47.1214767037974;
	Sun, 29 Jun 2008 12:17:17 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 29 Jun 2008 12:17:17 -0700 (PDT)
Message-ID: <ca0f59980806291217v7f0315dav2024532f1fd6c232@mail.gmail.com>
Date: Mon, 30 Jun 2008 03:17:17 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1214765178.6942.2.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <889404A5CBB14C15B464EDBB1AE338A8@fz>
	<1214765178.6942.2.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Jun 2008 19:17:23 -0000

On Mon, Jun 30, 2008 at 2:46 AM, Javier Mart=EDn <lordhabbit@gmail.com> wro=
te:
> El dom, 29-06-2008 a las 20:11 +0200, Felix Zielcke escribi=F3:
>> Hello,
>>
>> I reported this already on Debian as #488235
>>
>> grub-probe -t fs shows ext2 for a filesystem created with e2fsprogs 1.41=
WIP
>> from Debian experimental
>> with extent and flex_bg
>> I didn't get grub-probe working with the loopback device even though I a=
dded
>> it to device.map it still complained.
>> The attached image is a 10 mb ext4 made with mkfs.ext4 without any speci=
al
>> options just the extent and flex_bg features enabled by mke2fs.conf
>> If I make that on a 100 MB Disk in VMware grub-probe -t fs shows ext2 so=
 I
>> think it shouldn't be different on that 10 MB file
>
> ext4 on-disk format is very similar to ext2, but backwards compatibility
> is broken by the extents option (and iIrc, a modification in the inode
> format?). Thus, we need to patch our ext2/3 drivers so that they reject
> mounting a filesystem with the "extents" feature bit set, as a temporary
> solution. Then, we can develop an ext4 driver that understands the new
> format.

Hi,

I think it's not difficult to add extents support for grub2. Is the
feature stable now, how many distro enable it by default ?

--=20
Bean


