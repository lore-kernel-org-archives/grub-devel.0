Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lv0Q8-00077B-1F
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 22:36:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lv0Q4-00076a-Qw
	for grub-devel@gnu.org; Fri, 17 Apr 2009 22:36:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lv0Pz-00076O-D5
	for grub-devel@gnu.org; Fri, 17 Apr 2009 22:36:39 -0400
Received: from [199.232.76.173] (port=36422 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lv0Pz-00076L-8D
	for grub-devel@gnu.org; Fri, 17 Apr 2009 22:36:35 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:62625)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lv0Py-0003ZU-Qj
	for grub-devel@gnu.org; Fri, 17 Apr 2009 22:36:35 -0400
Received: by ewy4 with SMTP id 4so1129507ewy.42
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 19:36:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=BrvrJvo5m7C8o3mLWpvx8gFN+kcAgEakCrEa1aGVlcM=;
	b=JHnylTqfz+GbFJtUbIEVHKdVYeICvJR0CruH/DCVlz7gle0HY4oSECmqP6mFTqHC/y
	kikqYXZ5UD266RUMFVoYlfhSDnFOgbmPUwh7xB1YzXzFP0K11s6S6iXiaEBWbfGQV2iu
	PiGMuwuh3PAnWXFtmd5TKgic0ms2sXzE5qfxk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=P3DmM5zL2kdfln+B0qszsbR1NQWrHQIgLFg87xY7CzjQy16PIZaaoqzkYpOuGLf/og
	iS6x12RVthmDrimFcOWM4PA0oqrNf3wY4d4s3MLL5EQ0EoUnAa2btEyDbglb3LgQ5UTM
	NUqKZDiyeRFjzQhDOAlUj8PfwR6ASCLhIsJ+g=
MIME-Version: 1.0
Received: by 10.210.20.17 with SMTP id 17mr1290563ebt.87.1240022193712; Fri, 
	17 Apr 2009 19:36:33 -0700 (PDT)
In-Reply-To: <1240021094.19677.29.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net> <49E5A102.40701@verizon.net>
	<49E5A394.8050108@gmail.com> <49E5A91C.3000109@verizon.net>
	<49E5AA2F.1060305@gmail.com> <1240003243.6449.7.camel@localhost>
	<49E90CCD.90207@verizon.net>
	<d7ead6de0904171646w5e8f7f0dia8cf80ab1158157b@mail.gmail.com>
	<49E91862.9090103@verizon.net>
	<1240021094.19677.29.camel@accesodirecto.casa>
Date: Sat, 18 Apr 2009 04:36:33 +0200
Message-ID: <d7ead6de0904171936s12bf8b65h2e8dec77513eee2e@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be7325eb0ac0467cb2ade
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sat, 18 Apr 2009 02:36:41 -0000

--0015174be7325eb0ac0467cb2ade
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

>
> we tell it not to touch the 640K-1M area?
>
On most machines this range is in ROM and VGA buffer so FreeDOS doesn't
touch it anyway

>
> --
> -- Lazy, Oblivious, Rational Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0015174be7325eb0ac0467cb2ade
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">we tell it not to touch the 640K-1M area? <div><div class="h5"></div>
</div></blockquote><div>On most machines this range is in ROM and VGA buffer so FreeDOS doesn&#39;t touch it anyway <br></div><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><div class="h5"><br>
--<br>
-- Lazy, Oblivious, Rational Disaster -- Habbit<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0015174be7325eb0ac0467cb2ade--


