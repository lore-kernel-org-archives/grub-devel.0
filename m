Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVTec-0001fH-8w
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2021 03:05:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42570)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mVTeY-0001f4-3l
 for grub-devel@gnu.org; Wed, 29 Sep 2021 03:05:18 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:26204)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mVTeV-0002OH-BF
 for grub-devel@gnu.org; Wed, 29 Sep 2021 03:05:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1632899112;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QV9ig9taiOEpf/kfOd3JnGPQ8XoE0+imLmqygXYTsAc=;
 b=l/UgwSxlTdlaTkdLA1Ah3CNdiRcW89HC4Uh/gF1JO4mZToedCwwvRbXH3N2OsE7ae/Kqv6
 jGSd31zqGrNmeMtXcv/kQxI84EfZSyDGKKLEzHyB4KUJZOjMyrp1A4StGYKYow4eiJA5Gp
 hJD/0ZgCK6pyZ/mOTcjO5f6xLK+QQx4=
Received: from EUR05-AM6-obe.outbound.protection.outlook.com
 (mail-am6eur05lp2106.outbound.protection.outlook.com [104.47.18.106])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-31-wgwG8BBnMLGexe2-EV3Y-Q-1; Wed, 29 Sep 2021 09:05:10 +0200
X-MC-Unique: wgwG8BBnMLGexe2-EV3Y-Q-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AqZjRJeyk3Kd70i4v0Qbil5UR5TOwjre/JJkdHkPIeoiamnYEQoMfpBXNyT1ACmfpCGsVNfETWKcEqtpnCsm38Tnb07TVKHsImGgKvfhtEDU0n04Oo4iOoSvySDc05VlyNN5ne1lXIu/BB/D8Jfrd059/Ykct4X/E6cF3PXmbjE4cdC0ymOu3oDu720e4l5RPEyJHeLq0lmhjMeaOUtCyhBXxBlFnKAWXX/YLBAUZcYOnhwY8ngj87xm4n1BDFDz2m+SvCPjHbjG+cMmE/Xu5RLrlxmb0BOoH1XwVqiH3pVOoPEze7y7NJfX6nHkOP9mtvec/ObJTSlyzr0nWoEJNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=bcB1Bt7Rl3FO15nlYxv+1AIK6SAAG4GEK90oTl66Zcw=;
 b=CASffwJnyQsCyVOcJyc6pHYgEaXp0X+8CKJPrFZwvoo0cqHeyTy7Z0sVRjyIhHiBCQ3XBdFT09MT6p5aMZlIo0pGgIFQpXEqY7kfQT+b5yw54vT7v666Q4mHEjr36DgHNE7LS8E+CHW/0QmzY5UxyfniYzJB2BEf38CF2ykTLdVGpRPeO3hGUxWGl/Uu7L4l2Pu39oFLoy9hMldlHQV94uZhhBmAcpWwUBxmc7BoqwVrS2Vz8J9ytVcv/YeJFXRXrPlpNJDyjgUufzRXM7XoMrCumFzbpxDccPDoE216Pw8RaORiEy8ASVZgfD3LuNzXqnLqxTdCu8fSUUHIKLeBog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com (2603:10a6:20b:105::22)
 by AM6PR0402MB3783.eurprd04.prod.outlook.com (2603:10a6:209:1b::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4544.18; Wed, 29 Sep
 2021 07:05:09 +0000
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097]) by AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097%4]) with mapi id 15.20.4566.015; Wed, 29 Sep 2021
 07:05:09 +0000
Message-ID: <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
Date: Wed, 29 Sep 2021 15:04:59 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.1
Subject: Re: About the code style requirement
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
From: Qu Wenruo <wqu@suse.com>
In-Reply-To: <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: BYAPR02CA0011.namprd02.prod.outlook.com
 (2603:10b6:a02:ee::24) To AM7PR04MB6821.eurprd04.prod.outlook.com
 (2603:10a6:20b:105::22)
MIME-Version: 1.0
Received: from [0.0.0.0] (149.28.201.231) by
 BYAPR02CA0011.namprd02.prod.outlook.com (2603:10b6:a02:ee::24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4566.14 via Frontend Transport; Wed, 29 Sep 2021 07:05:07 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 180d092a-0542-48f1-406c-08d983177952
X-MS-TrafficTypeDiagnostic: AM6PR0402MB3783:
X-Microsoft-Antispam-PRVS: <AM6PR0402MB3783F557BC75B635707B7A7CD6A99@AM6PR0402MB3783.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: h10Es8nib2NjosW/FBnnknbxUMPG2+BKJg3bTwrzks2fcptreYAnKjNTDstL+OgMS34t1rYQr3I+uTwH9DLTAzewn6e0d3sQCd+dkKBzs4oxop/Onmgnk3CjA6QlOREy+icdL9f5U1Gg9DK0SN9heAH5WcJVSAISzmtqobrBbrMqHqzHYMqNAM6/irjGsipBoVVVX4D7taVSb4R+sb4LLuVZGAlCxFtexPvby8cl57VCn/RaLYp0octEMRTNpVyi71qHJIPY8G19N4/qsTNRpvwEWCsCS6eGAVkO2IoTNVIhKhJWnIo7hmDwWSans6+fuhopdnjHodKi0HjK5dse1xMoHERjV9iQ868rvTY8Aaa+F67IyUVqw7lMa1SgnGcQgQlXSpzm0b0jH3T4rn0Bkd7mTwexTnaLTnM6dhAE+fCop8DJFzXGV5Af9AGsC0d01J7d3b4RB4944wbBIemHSdiGpnkdUBK4yD+o9cBR8acpOmVwSHo9n3iPGjCP4T60JqBle4OrDMh5idaJV3cEgASAxbPpsW/ywKRApdMjgqM23QBevxxZ40WO6Nqw2dD2MtifgO3OHKgjiWPh+YbOcgYb2LqF0+r00Z8Fwzcfo75F7K/3XE53FKHF2MDFG3BvPhWZ1toFYUC5I+pC+HuwY/SEWLluDHcgw6uCx2vWe8QtIq7PpKSn77R4rxJEWU5iX0Rp4aTh+vSGvCOwGzL9g7PdwDnvEES+Nl4QELLOTYhUYPInng62smQPh+4Vok9qHJiZ+SvQ/pY9ajYs5NOhn1nXyahIWfv0uZTbZmpJJ+Nv4HXSwFO1cXYp2b9SEdssUMd+CEeIvcWefr2JTS7SscUsbPKYlDXveNO9fef4HtE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR04MB6821.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(8676002)(83380400001)(36756003)(66946007)(53546011)(6666004)(26005)(66476007)(2906002)(16576012)(8936002)(110136005)(186003)(316002)(31696002)(966005)(2616005)(956004)(6486002)(31686004)(6706004)(38100700002)(86362001)(66556008)(5660300002)(508600001)(78286007)(45980500001)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dBSbTPS9kO8++jOaOkQlC4+GwzwBWlTuZE/lRe8J9A8KcErFRnCwznO591zT?=
 =?us-ascii?Q?Ui1qRm859HiaUzrStmEnvvefNTm4zh6kwn2LXUq90uilSQvm8Jgwktzj37OI?=
 =?us-ascii?Q?aLdhASbHzJY7/lTESyzKy4Pxik2WkGaGf30MBBqk2+pHV9oALN7Z6et3d04J?=
 =?us-ascii?Q?nWF+TIY01wvxK9uBCW7gth7yZ56P1H2vyXbnKn10M30LiVaSO8zlxwRTqUM5?=
 =?us-ascii?Q?mhDqQRTbO35RBaidoc7OHd3vZdILfQanI+8jhbkWi08V6kq67HzMjD5JESzI?=
 =?us-ascii?Q?swWsnMyc7H2loV8HW0Yz60Mz6SZ+86Wk999RaEag1EqFU0XK3TjaR5PGfCYI?=
 =?us-ascii?Q?pHW47niu5fgpYaQohEHOCkop21LdlpPVZ+0NptzGQut1QBfFkAC8Kcoox/WV?=
 =?us-ascii?Q?y/zy7EXH8pnDJtd8dzaA1YKJrEJn0dLej2gRlQGIQcgd+ARXgVjJlPk+Id+y?=
 =?us-ascii?Q?xwUt92MCNB48gdjV1kIrAd+tSad+r1JSbYOE/PyhWQEvnXtu3aBqkOVClfjX?=
 =?us-ascii?Q?CkEzda9BN0Hua1oFGTWk31TYp+dDFN8KQ8d6+LVhvAVVjV56UuhkjiOZuS1f?=
 =?us-ascii?Q?a8IaPk1Ax5EiCBj07m9687f4OxvD0zXez90Hd1CZHrHqdRrS3/ZWJgZM7nOJ?=
 =?us-ascii?Q?vbENerQymAzleoy1BUrsqFsMsfWQK+fPmLsNvc7wyevuUNt4GLfTnMmO1lZw?=
 =?us-ascii?Q?1ne7fqKh+FkEbsEU1iBUCa77/bDHdFhhmSzDWyJjtIxmVpvNNxPgiTgVRwAk?=
 =?us-ascii?Q?bJh/unqN7wWgQyIHRg4YRmpGwWw0Y+Sso3O3YWCM8JoRMD6TfRn/FUXIOjwl?=
 =?us-ascii?Q?Q31wGf1+ByAUaiRB5To0IduEZLcm0wfuGnxcZ87RaM8uKlqdp3fr/ooMCu4T?=
 =?us-ascii?Q?PmjUp2/2gRLJb9wMMffEQxS8odEa9kBmG/ZnVSXxvLUSS968sKjMPjhlOSnN?=
 =?us-ascii?Q?hjn1y+GmTzBc3F5C3hXo8nzIs3SPX1eLApDjSyX/dUDKFSucM3+AMIshmGRi?=
 =?us-ascii?Q?C8rurEcJqcmWnRPwAX6qlPJ+WpRR6ybC4zBekp2+t2aSM72nt/wNmFQNDd76?=
 =?us-ascii?Q?GG3KmlCYG2GS6wav8k+MCjdYVowFW0iWGvCeq0EokfVHkIg7KfdGuz7o2ige?=
 =?us-ascii?Q?soaPuJUkyxjPdqs0kTvdUm0fumDAAGAKz5qP+2LVTHWUo94O3s8w1On6hX38?=
 =?us-ascii?Q?JuvmAgKcZkiqRRMPbuyUZ+EgPkuF38t8PC+iSupb0XsGeMTHF8btJg3gxUGs?=
 =?us-ascii?Q?geZKAfosriTA+3xQTdJ9rjXm5P/4t0bkigehYc2ltXQXj6aQLmAlLz9+wNCA?=
 =?us-ascii?Q?TYE6LJeS5S6sAEboexlG415e?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 180d092a-0542-48f1-406c-08d983177952
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6821.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Sep 2021 07:05:09.5373 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KvmQq/ymnUYxXrsgQJM8SlzqbCLU+tsQWif9TR98jj+8WPcNTRJ4oaQC5cskKczo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR0402MB3783
Received-SPF: pass client-ip=194.104.109.102; envelope-from=wqu@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-2.562, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 29 Sep 2021 07:05:18 -0000



On 2021/9/29 14:34, Vladimir 'phcoder' Serbinenko wrote:
>=20
>=20
> Le mer. 29 sept. 2021, 07:42, Qu Wenruo via Grub-devel=20
> <grub-devel@gnu.org <mailto:grub-devel@gnu.org>> a =C3=A9crit=C2=A0:
>=20
>     Hi,
>=20
>     I'm recently considering to cross-port btrfs-progs/U-boot btrfs code =
to
>     GRUB, so that we can have more unified code base, with more features
>     (and of-course bug fixes)
>=20
> Did you check the license compatibility first? GRUB is GPLv3+ project=20
> and we can't accept code that is GPLv2-only. What license is the code=20
> that you want to use?

Oh, didn't know there would be license problem.

Then it would be complex.

Quite some code is directly copied from kernel without modification,=20
those should still be GPL-2.0 only.

For code already cross-ported to U-boot, it's GPL-2.0+, I guess it would=20
be OK there.

But from what I see in btrfs-progs, most of them is still GPL 2.0.

I guess during the cross-port to U-boot, I have already broken the GPL=20
2.0 requirement...

Any advice on this problem?

Thanks,
Qu

>=20
>=20
>     But the first blockage I'm hitting is the code style.
>=20
>     It looks like GRUB is using its own code style which is not found in
>     kernel/btrfs-progs/U-boot.
>=20
>     But I didn't find where the code style doc is, so is it a hard
>     requirement to follow the existing style even we're cross-porting mos=
t
>     code unmodified from other projects?
>=20
>     Thanks,
>     Qu
>=20
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>     <https://lists.gnu.org/mailman/listinfo/grub-devel>
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


