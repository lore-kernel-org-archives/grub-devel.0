Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnZ0b-0003ZS-9L
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 14:18:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45463)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnZ0Y-0003Xw-0N
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:18:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnZ0W-0002Tb-Mv
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:18:13 -0500
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:48312)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnZ0W-0002TS-FK
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:18:12 -0500
Received: by mail-wg0-f52.google.com with SMTP id x13so12548080wgg.7
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 11:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=uPKs3qEpxwY5V2IaZDzcM1sBSyUcDzPmhsxBahEWal4=;
	b=GVuyi5UEU1RkJxKvptqNVnIjg0/IlRBeK/m/dn/gUGSQbM7r4nQ1fpgZabkJWnuSko
	43kcPDmefePfrwdgXX5PgK3YOQMxLE6nEsk6QQhacl0YbPop2iIEOKirTHJ7nSGN7mHz
	C7gYo6sZlfMA7v5M7qx/ab5CdH/0XjQzO6kMKsFZkWWkYAcVE+hpMeBNMcPHlbrTBN5A
	g3GNVyFl/gu+umP/Vd1USvm61iE8b+UH+0o8LFECV8K90XL2okYMJiyaXSUqpUJt+lDA
	Hxrm8uIdXT4sW4s5Y//fGU00F/Ft7f9nnz94IQqXdzrB4PVdI+octDwqk2YK0Go5hzU3
	7gLA==
MIME-Version: 1.0
X-Received: by 10.194.94.167 with SMTP id dd7mr3595194wjb.43.1386011890832;
	Mon, 02 Dec 2013 11:18:10 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Mon, 2 Dec 2013 11:18:10 -0800 (PST)
In-Reply-To: <CADtfRCXc5TU9Znt00s8KqWZOuLV36MxtiJvdia6RgasJLps5=w@mail.gmail.com>
References: <527E2FBD.6060501@gmail.com>
	<CADtfRCXc5TU9Znt00s8KqWZOuLV36MxtiJvdia6RgasJLps5=w@mail.gmail.com>
Date: Mon, 2 Dec 2013 23:18:10 +0400
Message-ID: <CAA91j0VSMfG1VX0bZ10y3DivatHVcF3+=_-oE+QRU1WPsHunzw@mail.gmail.com>
Subject: Re: Install_c merge intention
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Mon, 02 Dec 2013 19:18:15 -0000

On Mon, Dec 2, 2013 at 11:09 PM, Jonathan McCune <jonmccune@google.com> wro=
te:
> On Sat, Nov 9, 2013 at 4:51 AM, Vladimir '=F6-coder/phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>> Hello, all. install_c is feature complete and I intent to make it
>> upstream unless issues are raised until 16 Nov. It's available under
>> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>
>
> I just realized that the option --grub-mkimage is now accepted silently
> without having any effect in
> util/grub-install-common.c:grub_install_parse(). This makes it no longer
> feasible to easily wrap the mkimage command.  While most of the meaningfu=
l
> reasons to wrap grub-mkimage have now been added to grub-install, I've ru=
n
> into something I'm struggling to work around:  How do I add custom conten=
ts
> to a load.cfg, since util/grub-install.c seems to unconditionally
> grub_util_unlink(load_cfg)?
>

Could you provide examples of your grub.cfg usage? I think we need to
have more real-life use cases to understand better how and when it is
used.

> As a second concern, I think it is more appropriate that passing
> --grub-mkimage to grub-install is now an error. Existing scripts that use
> that argument presumably do so for a reason, and it has taken me longer t=
han
> I would have liked to invest to root cause why my wrapper was not being
> invoked.  I'll follow up with a (tiny) patch.
>
> Thanks,
> -Jon
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

