Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oaDp2-00019q-V3
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2022 06:16:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44706)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1oaDov-00018m-Qs
 for grub-devel@gnu.org; Mon, 19 Sep 2022 06:16:13 -0400
Received: from mout.gmx.net ([212.227.15.19]:37041)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1oaDop-0003rV-T7
 for grub-devel@gnu.org; Mon, 19 Sep 2022 06:16:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1663582560;
 bh=qJ7sdUcBjLtHnSUlXhynOJ5hq5n/fwHpQ+BJdm9vXFE=;
 h=X-UI-Sender-Class:Date:To:From:Subject;
 b=MD/zFkuDyMn3adHbmUOJSbGN+ZHHGwe8UOiLg4OOuJMsXS2OFHvZKijA3vhZKg2Ew
 EiqTjY17n4PmzXZgTHhcX9aYOzL5/0yRkqHAkFVC/kcr1/18u3Hl/WLO1DM7TZVYV5
 0d4Otyw81s5lVvmPKMeG/UJjMZGeQtZIoy0BYJc0=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.6] ([131.228.32.166]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MuDc7-1pQH4M3HNF-00uW9S for
 <grub-devel@gnu.org>; Mon, 19 Sep 2022 12:15:59 +0200
Message-ID: <0aea9d21-833a-5667-53b5-93ad2e301c8c@gmx.de>
Date: Mon, 19 Sep 2022 12:15:58 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.0
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Michael Lawnick <ml.lawnick@gmx.de>
Subject: Q: How to use grub_tpm_execute?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:oTNisiN1ktQZ5AJnH4il2ZzhDsYrB4PYw5rmKaRHXu06ZkSVbH3
 ZJuwsfwlaeVKniJ9JbF2UtmnHE5sVDCYicE3eP/Nk4Z80mKkifRUps3CDS6oiJZ+9RIhuoq
 77zmhD8iwHs1hWQ4XBUMbu+7/9AbUiT1KL4eNWdT3Rxw7qe3s+u3NCMvvlAj8X02uH3BBdl
 LBgV6jhPrAowzqUMmmBmA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:Iuwl5ouQ3CE=:w5/rlGFx+YFJtmBlOojKva
 wlZw0qzIPaGrHpPW6QD8pyA661pqz0q49OzFTKVg9Aa83JwOddQDBTfDMT+WCd11xNPgeJIP3
 ZrVMTYvikM1GqxhrFbZBXo2TF2YhqKj1+XUb2jUiMh5mVliXFkY1ZehzpYFxNqrqqY9j6+NkW
 zHB7wfDU8iMJUvr/jNMzW/9pyLKFyZbG/QNC9iZrly8sbIDlINQ8dSM/HdOeAaG8qzUV0nD0O
 psUutrA8f3luQGw91Pf1yucksev0OH23aTU3Xgf2I57zlniKgxFYz9mNN091KDPYQC3yEGPbe
 F1k49yz6QAstF+0o8gfYFg5rn9KrQtO90EP21CtXZc5ju0flYhTEFGNP1KVCSlNKVoLOo1apS
 DSfNDkCAzifeZOvRyTpyK5SOqlTNpw8lZqsEIxyx6AQr3xBPFS+lGVRDDCBEc4L2codYYyDd3
 0hy/VtoIjCU7EqNQq52OFc73O9GL7OyH6FvgTPSCOEYqouw0YJui8NyUtFQ5Um+cpS9e3LdUJ
 FkW6Mnj5XGiabsOYumpYdxBHEDPcvE7kel4fPJznqssYKogXYAI/pISxkG5MWRSDrx70mMTud
 clDIFKHdyK/79u+bExl6fonp5OXpGvPY0YUUJ53TMkMldQygeGpaq4xsnmrZmU+LHfOjuvQ3X
 GC0CaP98jBvFpcsFsTJzBhaoga5OVYSTits2azhDPd6lOlVFAHDu4g1eFqI0om1zC703SthO1
 +PjyxCUV2h1MbZ5XhwsYmEGCzMULOwx74KK91nHPRxBZYizuXPKAaEPRp3FO08oYv1boIKFY5
 KRF0cH7Nz+Rm4lbZWlwsFHWa2/eFOsu/8WA4ZfDBl3Y10A46n9gUt+fn48o4I7ILzF3b8NSpS
 g/2jMqg0izsQbs+RxhpzlZSlyfrRoZeQ0WnnVyLdfX5ME0ExvD4X3Lpvg2jHJD3x24C01PLdv
 oPhyOGjwUZ3d/qLo9YdJ9aBCVLFnpeaQE6uHX4SP8FCY4wyDadbSCgK4uMRiNkiIIQHPnWA6W
 N5CvQphN+zzT3kO2uWjO74X2K5/t4v83qNelQI1LyT3Pntqbvv+o5RQw8nSeKckKjtidLoK4v
 jEfTUJeprwLfhTaha4gAV1iKtPuj1ty2LTJWY2RIxJKKgVyj4rIpwuGRKUT9cABiYOXZOpArk
 lBSzSpVjElaHph9zUj46zjQf5X
Received-SPF: pass client-ip=212.227.15.19; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 19 Sep 2022 10:16:14 -0000

Hi group,

we have bootloader which is supposed to provide TPM access to GRUB via
EFI_TPM2_GUID and I try to take this in use. But the implementation in
GRUB looks a bit confusing and I can't find a real life example.
Can anybody provide something like get_version so it gets clear how the
parameters to grub_tpm_execute need to be populated?
=2D-
KR
Michael

