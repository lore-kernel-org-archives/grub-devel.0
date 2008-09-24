Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiW6y-0004TH-Lk
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 11:17:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiW6x-0004Re-Gz
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:17:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiW6s-0004LK-N8
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:17:02 -0400
Received: from [199.232.76.173] (port=54429 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiW6s-0004L7-HV
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:16:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:48258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1KiW6r-00038y-U1
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:16:58 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1811624tia.10
	for <grub-devel@gnu.org>; Wed, 24 Sep 2008 08:16:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:reply-to:to:subject:date
	:user-agent:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:message-id;
	bh=vE3My2evDLOt7yl0kGeORWXgX4+jQnguninHb/JA/hY=;
	b=kK1uWBE+Qz7iQU+Sc62HuuThQubwd2Y1mJVvx4bn7Z7zolk4O0GwtuVhebnisF+5N6
	P6kFh61PmCUhoDP1oDlxVXHyxG1r9h+pv2sa05ZJ1oUnqUb7CclPoczA1Duz+zzsL+de
	9JLzo9cHMVbNgSolkla2oYOLOGczjV3ThLwpw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:reply-to:to:subject:date:user-agent:references:in-reply-to
	:mime-version:content-type:content-transfer-encoding
	:content-disposition:message-id;
	b=ZHzDLvBglbY/fP8vRkKo3JNMcf1FI7col+WXADIyP8MkCR2qPfBol7Hh0Rc0rwDmP0
	ol7gWdj0ued7mbRV+/j2VIT30z+GpZkUtGbGuwwgv993H8Fk8zxJpJPcV6Df1bO++zg8
	wiXAHRoL+9jct6bAOIaop3Hgua99p9ExYY00Y=
Received: by 10.110.70.17 with SMTP id s17mr9606867tia.27.1222269413527;
	Wed, 24 Sep 2008 08:16:53 -0700 (PDT)
Received: from debian ( [202.78.237.80])
	by mx.google.com with ESMTPS id y5sm1372905tia.15.2008.09.24.08.16.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 24 Sep 2008 08:16:52 -0700 (PDT)
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 24 Sep 2008 20:49:50 +0530
User-Agent: KMail/1.9.9
References: <200809232051.22749.bakshi12@gmail.com>
	<200809242004.55495.bakshi12@gmail.com> <87iqsltxb7.fsf@xs4all.nl>
In-Reply-To: <87iqsltxb7.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200809242049.51271.bakshi12@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 summer code theme in debian?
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
X-List-Received-Date: Wed, 24 Sep 2008 15:17:04 -0000

On Wednesday 24 Sep 2008 8:17:56 pm Marco Gerards wrote:
> "J.Bakshi" <bakshi12@gmail.com> writes:
> > On Wednesday 24 Sep 2008 8:12:40 am Bean wrote:
> >> On Wed, Sep 24, 2008 at 12:19 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.f=
i> wrote:
> >> > J.Bakshi wrote:
> >> >> In my debian lenny, the grub2 has very simple look. I know it can be
> >> >> tweak to get ubuntu style graphical grub2 interface. After searchine
> >> >> google I have found the Grub2 summer code project 2008 and I have
> >> >> downloaded the theme folder. But I can't understand how to include
> >> >> the theme file in grub.cfg. Please let me know how to use those the=
me
> >> >> with grub.cfg.
> >> >
> >> > Integration of the Summer of Code 2008 codes are still
> >> > work-in-progress. So at this time this is not possible. You have to
> >> > wait a bit in order integration to be completed.
> >>
> >> Hi Vesa,
> >>
> >> The integration process seems to be halted, I wonder if there is
> >> something wrong. IMO, we can commit the patch if there is no serious
> >> breakage, we can fix minor issues later.
> >
> > Then how can I use those fancy gfxterm in debian ?
> > I have seen those are in action in kubuntu, suse etc... even I have
> > downloaded successfully all the images, fonts to get the winter theme. =
Is
> > not there any alternative to use the theme ?
>
> Patch things yourself.

Thanks for your respons.
Whare I can get this patch and how to apply the patch ?
Kindly let me know.


>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel




