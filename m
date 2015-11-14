Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxS97-0001qZ-FI
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 23:09:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=876076e2d1=jbacik@fb.com>) id 1ZxS95-0001qL-Qf
	for grub-devel@gnu.org; Fri, 13 Nov 2015 23:09:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=876076e2d1=jbacik@fb.com>) id 1ZxS91-0001wt-Ms
	for grub-devel@gnu.org; Fri, 13 Nov 2015 23:08:59 -0500
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:37618)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=876076e2d1=jbacik@fb.com>) id 1ZxS91-0001wh-IJ
	for grub-devel@gnu.org; Fri, 13 Nov 2015 23:08:55 -0500
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.15.0.59/8.15.0.59) with SMTP id tAE48RbY002046;
	Fri, 13 Nov 2015 20:08:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=from : to : cc : subject :
	date : message-id : references : in-reply-to : content-type :
	content-transfer-encoding : mime-version; s=facebook;
	bh=pTmaGYOj60OOhEVISy/qIp3fnz8hp5qcIE1MRVVJhno=;
	b=iIVrbpKPo6ry/lh3tdC6cKL1Ww0Urpx+Ox2FRtb1YNZGgeYxa64g3c/h2DC0896T4KOk
	Pu3/rxVJ4rgQbm3Mqy6DppAy8fQQsP9pmrXDwi88Kj12nDmKs+PN/TMhEfgcToqn1IVE
	aHXTaRmxYvazQnwCBb7fSNWMVVVDitci5ek= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by m0001303.ppops.net with ESMTP id 1y1duhv3ra-1
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=NOT);
	Fri, 13 Nov 2015 20:08:52 -0800
Received: from PRN-MBX01-2.TheFacebook.com ([169.254.3.204]) by
	PRN-CHUB05.TheFacebook.com ([fe80::9886:b2c2:db18:5ba7%12]) with mapi
	id 14.03.0248.002; Fri, 13 Nov 2015 20:08:48 -0800
From: Josef Bacik <jbacik@fb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] efinet: check for broken firmware
Thread-Topic: [PATCH] efinet: check for broken firmware
Thread-Index: AQHRHZaLRoux6Tu02kq812ga3pTF5Z6adFGA///CboCAAFYzAP///ukAgADVioD//4fAng==
Date: Sat, 14 Nov 2015 04:08:47 +0000
Message-ID: <D228DF3D-D4D9-4E5C-9372-AD6E963EE29B@fb.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
	<CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
	<56463B5E.7000600@fb.com>,<5646A82F.3060503@gmail.com>
In-Reply-To: <5646A82F.3060503@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2015-11-14_05:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 67.231.153.30
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Kernel Team <Kernel-team@fb.com>, The development of
	GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 14 Nov 2015 04:09:00 -0000


> On Nov 13, 2015, at 10:19 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
>=20
> 13.11.2015 22:34, Josef Bacik =D0=C9=DB=C5=D4:
>>> On 11/13/2015 09:38 AM, Vladimir 'phcoder' Serbinenko wrote:
>>> Please try the patch currently used in Solaris flavour of GRUB. I think
>>> of upstreaming their mnp driver
>>=20
>> This driver doesn't work at all for me.  I may have done a bad job
>> porting it, or the firmware is even crappier with MNP, either way it's
>> completely unusable.  I'll fix up this patch and send it along.  Thanks,
>=20
> So that I understand. You have a system where a) there is MNP Binding Pro=
tocol on network device and b) this does not work? Or your system does not =
offer MNP Binding Protocol for device?

There is a MNP binding and the driver does not work. It sets everything up =
right but doesn't transmit or receive properly.

I figured out why my original approach wasn't working and why it works if I=
 don't switch to exclusive.  I can now switch to exclusive and have things =
still working, just fixing up the patch now, I'll finish it on Monday and s=
end it out.  Thanks,

Josef=

