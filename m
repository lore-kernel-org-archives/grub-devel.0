Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSLvC-0001Ec-1q
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 09:04:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53496)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iSLv8-0001EK-C1
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:04:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iSLv5-0004Bg-Sd
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:04:25 -0500
Received: from mx0a-00190b01.pphosted.com ([2620:100:9001:583::1]:64210)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iSLv5-0004AK-82
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:04:23 -0500
Received: from pps.filterd (m0122332.ppops.net [127.0.0.1])
 by mx0a-00190b01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 xA6E2Wdg016482; Wed, 6 Nov 2019 14:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=jan2016.eng;
 bh=8eMlic0mZVdFEB+lwG1hpc2T42kmtL5sFGRe7iCGXsc=;
 b=ZjZwOGbvfPBF8K20esbNt530Mx6534vyslPBkxuz45A0cppSaKChSMjE++3MbuWnbT+Y
 wGP+42uWQoI0HzcBIUKMuufZij99aUjNPdeveVmTN1eC8+LbgzXJGn2Xp2tLR7mbn5E+
 KeUxYCRT/JAIHy+AqhH8hmA3nz8Kh8mmeceUtGfgMarG1NUSQq+UAEiAy3baox0cQjKI
 F37JaEjT5wkDo/lnkvCR9QOIOlivsGLhIMYWHj1b72n210+Mvog0MgswB54Zm8RQE8h3
 0mRk/O6yKXk2ml9JQM/HvdODQcRHTffvpXR1D/pdc437BwstK2ZvSYWrT1Tons4lxM12 iA== 
Received: from prod-mail-ppoint1 (prod-mail-ppoint1.akamai.com [184.51.33.18]
 (may be forged))
 by mx0a-00190b01.pphosted.com with ESMTP id 2w12qpaeps-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2019 14:04:16 +0000
Received: from pps.filterd (prod-mail-ppoint1.akamai.com [127.0.0.1])
 by prod-mail-ppoint1.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xA6E2T6I024371; Wed, 6 Nov 2019 09:04:15 -0500
Received: from email.msg.corp.akamai.com ([172.27.123.32])
 by prod-mail-ppoint1.akamai.com with ESMTP id 2w154x5kxd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2019 09:04:15 -0500
Received: from USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) by
 usma1ex-dag3mb3.msg.corp.akamai.com (172.27.123.58) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Wed, 6 Nov 2019 09:04:14 -0500
Received: from lon-lp55b.london.corp.akamai.com (172.29.67.77) by
 USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) with Microsoft SMTP Server
 id 15.0.1473.3 via Frontend Transport; Wed, 6 Nov 2019 09:04:14 -0500
Received: by lon-lp55b.london.corp.akamai.com (Postfix, from userid 37336)
 id 53FECE0253; Wed,  6 Nov 2019 14:04:14 +0000 (GMT)
Date: Wed, 6 Nov 2019 14:04:14 +0000
From: Max Tottenham <mtottenh@akamai.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: Javier Martinez Canillas <javierm@redhat.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, Mathieu Trudel-Lapierre
 <mathieu.trudel-lapierre@canonical.com>, Mathieu Trudel-Lapierre
 <mathieu.tl@gmail.com>, <mjg59@google.com>
Subject: Re: [PATCH] tpm: Pass unknown error as non-fatal, but debug print
 the error we got
Message-ID: <20191106140414.GD20442@lon-lp55b.london.corp.akamai.com>
References: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
 <CAF_rnBTmaYMpAK9SfRvv1t+HwpRznuctjKUK=34a3vJJZcQ3xQ@mail.gmail.com>
 <7bc13635-52bd-9caa-14f5-312bffe682e2@redhat.com>
 <20191029104903.GD11778@akamai.com>
 <9e889498-9c31-fd92-eaeb-9b107d440fce@redhat.com>
 <20191106113733.vrd5v2czqueyhbuv@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20191106113733.vrd5v2czqueyhbuv@tomti.i.net-space.pl>
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-06_04:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=936
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1911060139
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-06_04:2019-11-06,2019-11-06 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=931
 mlxscore=0 adultscore=0
 suspectscore=1 bulkscore=0 phishscore=0 spamscore=0 clxscore=1011
 priorityscore=1501 impostorscore=0 malwarescore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1908290000
 definitions=main-1911060139
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9001:583::1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Nov 2019 14:04:28 -0000

On 11/06, Daniel Kiper wrote:
> CC-ing Matthew...
> 
> On Tue, Oct 29, 2019 at 01:12:34PM +0100, Javier Martinez Canillas wrote:
> > Hello Max,
> >
> > On 10/29/19 11:49 AM, Max Tottenham via Grub-devel wrote:
> > > On 10/25, Javier Martinez Canillas wrote:
> >
> > [snip]
> >
> > >>>
> > >>
> > >> I think that we should go even further and make all the TPM measurement
> > >> errors to be non-fatal. For example something like the following patch [0].
> > >>
> > >
> > > This poses a slight problem. For folks who rely on TPM sealed values
> > > this would potentially make the issue harder to address.
> > >
> >
> > I fail to see how making it a non-fatal error would make this harder for users
> > that rely on TPM sealed values.
> >
> > If the HashLogExtendEvent failed and the PCR were not extended, then the sealed
> > values won't be unsealed by the TPM. So it won't be less secure for users while
> > still allowing the system to boot for users that aren't relying on PCR values.
> >
> > And even for users that rely on it, I think that halting the boot is too extreme.
> > For example a user could have a LUKS volume key sealed with a TPM but still have
> > another key slot with a passphrase as fallback in case the PCR measurements fail.
> >
> > Even for the case you mentioned that EFI firmware could return an EFI_VOLUME_FULL
> > meaning that the extend operation occurred but the event could not be written to
> > the event log, then attestation software that not only check the PCR values but
> > also the event logs will determine that the logs are not correct and report that
> > the system is not healthy.
> >
> > Then you could reboot your machine enabling debug logs for grub and check if the
> > call to HashLogExtendEvent is failing and what error code is returning to address
> > the issue and troubleshoot.
> >
> > In other words, preventing the system from booting should be the last option in
> > my opinion and only for situations where there is really no other choice.
> >
> > > Maybe a compile time (or install time) option that allows a strictness
> > > policy to be set - those who don't care about TPM capability can let it
> > > default to printing warnings, those who rely on keying material sealed
> > > to TPM state can explicitly configure GRUB to halt the boot process on
> > > error?
> >
> > Yes, having a compile time or runtime option to choose this could work. But
> > I'm still not convinced that halting the boot process due a TPM measurement
> > failure is the correct thing to do.
> 
> I full agree with Javier. So, I think that by default GRUB should print
> warning about TPM failures and continue booting. Though user should have
> a choice during installation to disable that behavior and enforce halt
> at boot. Maybe even he/she should be able to choose which kind of errors
> (numeric values) he/she is going to ignore if any. Of course we can
> suggest in the docs which errors are pretty safe to ignore at boot
> phase. Or even we can set a reasonable default in the GRUB config.
> 
> Daniel

I think that makes sense, I think it's correct to assume that in the
general case this should not prevent the system from booting. 

As long as there is some sort of compile time ./configure option that
would allow halting behavior (which by default is disabled). It can be
tricky to read the error messages as they flash by before you get stuck
at a later prompt.


-- 
Max Tottenham       | mtottenh@akamai.com
Senior Software Engineer, Server Platform Engineering
/(* Akamai Technologies

