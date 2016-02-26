Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZALO-0001lm-3K
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2016 23:49:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZALL-0001j3-K3
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:49:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZALK-0004uM-On
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:49:31 -0500
Received: from mail-oi0-x231.google.com ([2607:f8b0:4003:c06::231]:36250)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZALK-0004uI-Jq
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:49:30 -0500
Received: by mail-oi0-x231.google.com with SMTP id w5so54871584oie.3
	for <grub-devel@gnu.org>; Thu, 25 Feb 2016 20:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=v59GVj9FKLoxTz1F7If3kLnNhqT/h7TAXvL/TXqK4Bw=;
	b=hsdMLRZ7Uzt9dvuSJqU2CHGOjR6zJlzftyllaYZOwK40EX/ThKsOTMnvebl5CvgTyK
	5r0LACn3jj+LbT8cH/ELqryThbyE6KrUPpUibixDab4lYHOCn76vENMo8lsZl9TmzME1
	rhOsmHWNnoF+IktufIUcRIIhbSFGIpkRGvP8k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=v59GVj9FKLoxTz1F7If3kLnNhqT/h7TAXvL/TXqK4Bw=;
	b=WMVt4FgTr8cgxL0k6KwXUFrDNNgl3pGad6EPe4Xr01rstSpZdhvUjtTUWtchqWad9X
	Jb0eJrbxgvNRL8ujKxe7OfHnOmUQrVGxL5q1iZ80lOQ+1TyysdQeQ3I3EET0R0IMLRYV
	JH2rgW6KiU2CWGdzyMje3+6MORb9OvL5ev0HWwP2c/Js+9L8npyO4ly+2k0UOMINq+bc
	WVUnLdIEv0cnjZ3NnjEzbdhK1Fm4bUmIDwLpRuVojc+oXpq3GoLfYUSIMpMIRX3nzEYo
	f4CFmJ0/zQhnGG3lM6RlI+PVSBd02v2px9pbP1pPfni0HZjsIuJecwiEC7JlvjJukYzj
	VMCQ==
X-Gm-Message-State: AG10YOSBjuCwzqI1+cjNvpx9SB2aIAiwmVqaDsZMAQL3Q0n/D1nFSMM0gXZs05gWObEeB4Dw2MWqjunEJvHoDMuB
MIME-Version: 1.0
X-Received: by 10.202.91.196 with SMTP id p187mr38526915oib.39.1456462170116; 
	Thu, 25 Feb 2016 20:49:30 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Thu, 25 Feb 2016 20:49:30 -0800 (PST)
In-Reply-To: <56CF7FB3.8000901@cardoe.com>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF7FB3.8000901@cardoe.com>
Date: Fri, 26 Feb 2016 12:49:30 +0800
Message-ID: <CADyBb7sZFEOBSMFRoMx20xhNP+KTe8mGdZas4dEROnEitZLNJQ@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v2 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Doug Goldstein <cardoe@cardoe.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::231
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Jon Masters <jcm@redhat.com>,
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Vladimir Serbinenko <phcoder@gmail.com>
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
X-List-Received-Date: Fri, 26 Feb 2016 04:49:32 -0000

Hi Doug,

On 26 February 2016 at 06:26, Doug Goldstein <cardoe@cardoe.com> wrote:
> On 2/25/16 12:39 AM, fu.wei@linaro.org wrote:
>> From: Fu Wei <fu.wei@linaro.org>
>> -@deffn Command xen_linux file [arguments]
>> -Load a dom0 kernel image for xen hypervisor at the booting process of xen.
>> +@deffn Command xen_module [--nounzip] file [arguments]
>> +Load a module for xen hypervisor at the booting process of xen.
>>  The rest of the line is passed verbatim as the module command line.
>> +Each module will be identified by the order in which the modules are added.
>> +The 1st module: dom0 kernel image
>> +The 2nd module: dom0 ramdisk
>> +All subsequent modules: UNKNOW
>
> Missing an 'N' at the end there. Probably worth mentioning that the
> ramdisk is optional as well.

Thanks for correction, will fix it.


>
> --
> Doug Goldstein
>



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

